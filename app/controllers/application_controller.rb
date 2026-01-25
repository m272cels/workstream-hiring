class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  helper_method :current_organization, :organizations_for_picker

  private

  def current_organization
    return @current_organization if defined?(@current_organization)

    @current_organization = Organization.find_by(id: session[:current_organization_id]) || Organization.order(:name).first
  end

  def organizations_for_picker
    Organization.order(:name)
  end
end
