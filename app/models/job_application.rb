class JobApplication < ApplicationRecord
  belongs_to :organization
  belongs_to :job
  belongs_to :candidate
  belongs_to :current_stage, class_name: "HiringStage"
  has_many :job_application_events, dependent: :destroy

  validates :job, :candidate, :current_stage, presence: true
  validate :organization_matches_job

  before_validation :assign_organization
  after_create :create_submission_event

  def move_to_stage!(stage, notes: nil)
    transaction do
      update!(current_stage: stage, **timestamp_updates(stage))
      job_application_events.create!(
        organization_id: organization_id,
        event_type: "stage_changed",
        hiring_stage: stage,
        notes: notes
      )
    end
  end

  private

  def assign_organization
    self.organization_id ||= job&.organization_id
  end

  def organization_matches_job
    return if organization_id.blank? || job.blank?

    return if organization_id == job.organization_id

    errors.add(:organization_id, "must match the job's organization")
  end

  def create_submission_event
    job_application_events.create!(
      organization_id: organization_id,
      event_type: "application_submitted",
      hiring_stage: current_stage
    )
  end

  def timestamp_updates(stage)
    case stage.stage_type
    when "review"
      { reviewed_at: Time.current }
    when "interview"
      { interviewed_at: Time.current }
    when "offer"
      { offered_at: Time.current }
    when "hired"
      { hired_at: Time.current }
    when "rejected"
      { rejected_at: Time.current }
    else
      {}
    end
  end
end
