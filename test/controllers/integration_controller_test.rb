require "test_helper"

class IntegrationControllerTest < ActionDispatch::IntegrationTest
  test "should get show" do
    get integration_show_url
    assert_response :success
  end
end
