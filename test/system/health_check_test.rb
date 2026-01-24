require "application_system_test_case"

class HealthCheckTest < ApplicationSystemTestCase
  test "visiting the health check" do
    visit "/up"
    # Rails 7.1+ /up controller returns 200 OK HTML with green background and no text by default.
    # Verify that the page loads without error.
    assert_no_text "Application Error"
  end
end
