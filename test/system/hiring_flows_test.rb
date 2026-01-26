require "application_system_test_case"

class HiringFlowsTest < ApplicationSystemTestCase
  fixtures :organizations, :hiring_flows, :hiring_stages

  test "viewing hiring flows" do
    visit hiring_flows_path

    assert_text "Hourly Staff"
    assert_text "Management"

    click_on "Hourly Staff"

    assert_text "Stages"
    assert_text "New Application"
    assert_text "Screening"
  end
end
