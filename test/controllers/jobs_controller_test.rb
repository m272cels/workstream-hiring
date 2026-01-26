require "test_helper"

class JobsControllerTest < ActionDispatch::IntegrationTest
  test "index shows jobs scoped to organization" do
    job = jobs(:crew_member)

    get jobs_path

    assert_response :success
    assert_select "h3", text: job.title
  end

  test "index filters by status" do
    get jobs_path(status: "draft")

    assert_response :success
    assert_select "h3", text: jobs(:host).title
    assert_select "h3", text: jobs(:crew_member).title, count: 0
  end

  test "create adds a new job" do
    location = locations(:downtown)
    flow = hiring_flows(:hourly_staff)

    assert_difference -> { Job.count }, 1 do
      post jobs_path, params: {
        job: {
          title: "Morning Barista",
          description: "Prep espresso drinks and open the cafe.",
          status: "published",
          employment_type: "part_time",
          hiring_flow_id: flow.id,
          positions_available: 2,
          pay_rate_min: 17.50,
          pay_rate_max: 19.00,
          location_id: location.id
        }
      }
    end

    assert_redirected_to jobs_path
    assert_equal location.organization_id, Job.order(:created_at).last.organization_id
  end

  test "create re-renders when invalid" do
    assert_no_difference -> { Job.count } do
      post jobs_path, params: { job: { title: "" } }
    end

    assert_response :unprocessable_entity
  end
end
