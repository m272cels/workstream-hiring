class HiringFlowsController < ApplicationController
  before_action :set_organization
  before_action :set_flow, only: [ :show ]

  def index
    @hiring_flows = @organization ? @organization.hiring_flows.order(:name) : HiringFlow.none
  end

  def new
    return redirect_to root_path, alert: "Select an organization first." unless @organization

    @hiring_flow = @organization.hiring_flows.build(default: false)
    HiringFlow::DEFAULT_STAGE_TEMPLATES.each do |attrs|
      @hiring_flow.hiring_stages.build(attrs)
    end
  end

  def create
    return redirect_to root_path, alert: "Select an organization first." unless @organization

    @hiring_flow = @organization.hiring_flows.build(hiring_flow_params)

    if @hiring_flow.save
      redirect_to hiring_flow_path(@hiring_flow), notice: "Hiring flow created."
    else
      render :new, status: :unprocessable_entity
    end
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

  def hiring_flow_params
    params.require(:hiring_flow).permit(
      :name,
      :description,
      :default,
      hiring_stages_attributes: [ :id, :name, :position, :stage_type, :description, :_destroy ]
    )
  end
end
