class HiringFlowsController < ApplicationController
  before_action :set_organization
  before_action :set_flow, only: [ :show ]

  def index
    @hiring_flows = @organization ? @organization.hiring_flows.order(:name) : HiringFlow.none
  end

  def show
    @hiring_stages = @hiring_flow.hiring_stages.order(:position)
  end

  private

  def set_organization
    @organization = current_organization
  end

  def set_flow
    @hiring_flow = @organization.hiring_flows.find(params[:id])
  end
end
