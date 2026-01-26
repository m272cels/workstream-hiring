require "application_system_test_case"

class JobsTest < ApplicationSystemTestCase
  fixtures :organizations, :locations, :jobs, :hiring_flows, :hiring_stages

  test "creating a job posting" do
    visit jobs_path
    click_on "Create Job Posting"

    fill_in "Title", with: "Morning Barista"
    fill_in "Description", with: "Prep espresso drinks and open the cafe."
    select "Downtown", from: "Location"
    select "Hourly Staff", from: "Hiring flow"
    select "Published", from: "Status"
    fill_in "Positions available", with: 2
    fill_in "Pay rate min", with: 18.50
    fill_in "Pay rate max", with: 21.00

    click_on "Create Job"

    assert_text "Morning Barista"
  end

  test "showing validation errors" do
    visit new_job_path
    click_on "Create Job"

    assert_text "Please review the errors below"
  end

  test "viewing a job" do
    visit job_path(jobs(:crew_member))

    assert_text "Crew Member"
    assert_text "Hiring flow"
    assert_text "Hourly Staff"
  end
end
