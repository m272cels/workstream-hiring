class HiringFlow < ApplicationRecord
  DEFAULT_STAGE_TEMPLATES = [
    { name: "New Application", position: 1, stage_type: "new" },
    { name: "Screening", position: 2, stage_type: "screening" },
    { name: "Review", position: 3, stage_type: "review" },
    { name: "Interview", position: 4, stage_type: "interview" },
    { name: "Offer", position: 5, stage_type: "offer" },
    { name: "Hired", position: 6, stage_type: "hired" },
    { name: "Rejected", position: 99, stage_type: "rejected" }
  ].freeze

  belongs_to :organization
  has_many :hiring_stages, dependent: :destroy
  has_many :jobs, dependent: :restrict_with_error

  accepts_nested_attributes_for :hiring_stages, allow_destroy: true

  validates :name, presence: true
  validate :single_default_per_organization, if: :default?

  after_create :ensure_default_stages

  def self.default_for(organization)
    return if organization.blank?

    organization.hiring_flows.find_by(default: true) || organization.hiring_flows.order(:created_at).first
  end

  def self.create_default_for(organization)
    flow = organization.hiring_flows.create!(name: "Hourly Staff", default: true)
    flow.ensure_default_stages
    flow
  end

  def ensure_default_stages
    return if hiring_stages.exists?

    DEFAULT_STAGE_TEMPLATES.each do |attrs|
      hiring_stages.create!(attrs.merge(organization_id: organization_id))
    end
  end

  private

  def single_default_per_organization
    return unless organization

    existing = organization.hiring_flows.where(default: true)
    existing = existing.where.not(id: id) if persisted?
    return unless existing.exists?

    errors.add(:default, "already exists for this organization")
  end
end
