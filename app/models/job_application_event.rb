class JobApplicationEvent < ApplicationRecord
  belongs_to :organization
  belongs_to :job_application
  belongs_to :hiring_stage, optional: true

  validates :event_type, presence: true

  before_validation :assign_organization
  validate :organization_matches_application

  private

  def assign_organization
    self.organization_id ||= job_application&.organization_id
  end

  def organization_matches_application
    return if organization_id.blank? || job_application.blank?

    return if organization_id == job_application.organization_id

    errors.add(:organization_id, "must match the application's organization")
  end
end
