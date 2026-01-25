class OrganizationSwitchesController < ApplicationController
  def update
    session[:current_organization_id] = params[:organization_id]
    redirect_back fallback_location: root_path
  end
end
