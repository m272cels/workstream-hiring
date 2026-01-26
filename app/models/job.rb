class Job < ApplicationRecord
  belongs_to :location
  belongs_to :organization
  belongs_to :hiring_flow
  has_many :job_applications, dependent: :destroy

  enum :status, %w[draft published closed].index_by(&:to_sym), default: :draft
  enum :employment_type, %w[full_time part_time seasonal temporary contract].index_by(&:to_sym), default: :full_time

  validates :title, presence: true
  validate :organization_matches_location
  validate :hiring_flow_matches_organization

  before_validation :assign_organization
  before_validation :assign_hiring_flow

  private

  def assign_organization
    self.organization_id ||= location&.organization_id
  end

  def assign_hiring_flow
    return if hiring_flow_id.present? || organization.blank?

    self.hiring_flow = HiringFlow.default_for(organization) || HiringFlow.create_default_for(organization)
  end

  def organization_matches_location
    return if organization_id.blank? || location.blank?

    return if organization_id == location.organization_id

    errors.add(:organization_id, "must match the location's organization")
  end

  def hiring_flow_matches_organization
    return if organization_id.blank? || hiring_flow.blank?

    return if organization_id == hiring_flow.organization_id

    errors.add(:hiring_flow_id, "must belong to the same organization")
  end
end
