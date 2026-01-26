require "test_helper"

class JobApplicationTest < ActiveSupport::TestCase
  test "move_to_stage updates timestamps and creates event" do
    application = job_applications(:crew_application)
    stage = hiring_stages(:hourly_screening)

    assert_difference -> { application.job_application_events.count }, 1 do
      application.move_to_stage!(stage)
    end

    application.reload
    assert_equal stage, application.current_stage
    assert_nil application.reviewed_at
    assert_nil application.interviewed_at
    assert_nil application.offered_at
    assert_nil application.hired_at
    assert_nil application.rejected_at
  end
end
