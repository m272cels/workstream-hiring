require "test_helper"

class JobApplicationsControllerTest < ActionDispatch::IntegrationTest
  test "index filters by stage name" do
    application = job_applications(:crew_application)

    get job_applications_path(stage_name: application.current_stage.name)

    assert_response :success
    assert_select "td", text: application.current_stage.name
  end
end
