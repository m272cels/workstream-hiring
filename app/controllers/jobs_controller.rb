class JobsController < ApplicationController
  before_action :set_organization
  before_action :set_locations
  before_action :set_job, only: [ :edit, :update ]

  def index
    @jobs = @organization ? @organization.jobs.includes(:location) : Job.none
    @jobs = @jobs.where(location_id: params[:location_id]) if params[:location_id].present?
    @jobs = @jobs.where(status: params[:status]) if params[:status].present?
    @jobs = @jobs.order(created_at: :desc)
  end

  def new
    return redirect_to root_path, alert: "Select an organization first." unless @organization

    @job = @organization.jobs.build(status: "draft", employment_type: "full_time")
  end

  def create
    return redirect_to root_path, alert: "Select an organization first." unless @organization

    @job = @organization.jobs.build(job_params)

    if @job.save
      redirect_to jobs_path, notice: "Job posting created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @job.update(job_params)
      redirect_to jobs_path, notice: "Job posting updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_organization
    @organization = current_organization
  end

  def set_locations
    @locations = @organization ? @organization.locations.order(:name) : Location.none
  end

  def set_job
    @job = @organization.jobs.find(params[:id])
  end

  def job_params
    params.require(:job).permit(
      :title,
      :description,
      :status,
      :employment_type,
      :pay_rate_min,
      :pay_rate_max,
      :positions_available,
      :location_id
    )
  end
end
