require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "shows organization overview and locations" do
    get root_path

    assert_response :success
    assert_select "h2", text: organizations(:one).name
    assert_select "h3", text: locations(:downtown).name
  end
end
