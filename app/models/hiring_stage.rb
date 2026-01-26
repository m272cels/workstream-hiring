class HiringStage < ApplicationRecord
  belongs_to :organization
  belongs_to :hiring_flow
  has_many :job_applications, foreign_key: :current_stage_id, dependent: :nullify

  validates :name, presence: true
  validates :position, presence: true
  validate :organization_matches_flow

  before_validation :assign_organization

  private

  def assign_organization
    self.organization_id ||= hiring_flow&.organization_id
  end

  def organization_matches_flow
    return if organization_id.blank? || hiring_flow.blank?

    return if organization_id == hiring_flow.organization_id

    errors.add(:organization_id, "must match the hiring flow's organization")
  end
end
