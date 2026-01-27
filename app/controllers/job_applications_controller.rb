class JobApplicationsController < ApplicationController
  before_action :set_organization
  before_action :set_job_application, only: [ :show, :update ]

  def index
    @jobs = @organization ? @organization.jobs.order(:title) : Job.none
    @stage_names = @organization ? @organization.hiring_stages.select(:name).distinct.order(:name).pluck(:name) : []

    @job_applications = JobApplication.none
    return unless @organization

    @job_applications = JobApplication.includes(:candidate, :job, :current_stage, job: :location)
      .where(organization: @organization)
      .order(created_at: :desc)

    @job_applications = @job_applications.where(job_id: params[:job_id]) if params[:job_id].present?
    if params[:stage_name].present?
      @job_applications = @job_applications.joins(:current_stage).where(hiring_stages: { name: params[:stage_name] })
    end
    if params[:top_matches] == "1"
      @job_applications = @job_applications.where("match_score >= ?", 80)
    end
  end

  def show
    @stages = @job_application.job.hiring_flow.hiring_stages.order(:position)
    @events = @job_application.job_application_events.order(created_at: :desc)
  end

  def update
    stage_id = job_application_params[:current_stage_id]

    if stage_id.present? && stage_id.to_i != @job_application.current_stage_id
      stage = @job_application.job.hiring_flow.hiring_stages.find(stage_id)
      @job_application.move_to_stage!(stage)
    end

    if @job_application.update(notes: job_application_params[:notes])
      redirect_to job_application_path(@job_application), notice: "Application updated."
    else
      @stages = @job_application.job.hiring_flow.hiring_stages.order(:position)
      @events = @job_application.job_application_events.order(created_at: :desc)
      render :show, status: :unprocessable_entity
    end
  end

  private

  def set_organization
    @organization = current_organization
  end

  def set_job_application
    @job_application = @organization.job_applications.includes(:candidate, :job, :current_stage, job: :location).find(params[:id])
  end

  def job_application_params
    params.require(:job_application).permit(:current_stage_id, :notes)
  end
end
