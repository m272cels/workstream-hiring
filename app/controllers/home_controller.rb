class HomeController < ApplicationController
  def index
    @organization = current_organization
    @locations = @organization ? @organization.locations.order(:name) : []
  end
end
