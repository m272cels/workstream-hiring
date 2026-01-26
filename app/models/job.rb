class Job < ApplicationRecord
  belongs_to :location
  belongs_to :organization

  enum :status, %w[draft published closed].index_by(&:to_sym), default: :draft
  enum :employment_type, %w[full_time part_time seasonal temporary contract].index_by(&:to_sym), default: :full_time

  validates :title, presence: true
  validate :organization_matches_location

  before_validation :assign_organization

  private

  def assign_organization
    self.organization_id ||= location&.organization_id
  end

  def organization_matches_location
    return if organization_id.blank? || location.blank?

    return if organization_id == location.organization_id

    errors.add(:organization_id, "must match the location's organization")
  end
end
