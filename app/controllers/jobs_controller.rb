class JobsController < ApplicationController
  def index
    @organization = current_organization
    @locations = @organization ? @organization.locations.order(:name) : Location.none

    @jobs = @organization ? @organization.jobs.includes(:location) : Job.none
    @jobs = @jobs.where(location_id: params[:location_id]) if params[:location_id].present?
    @jobs = @jobs.where(status: params[:status]) if params[:status].present?
    @jobs = @jobs.order(created_at: :desc)
  end
end
