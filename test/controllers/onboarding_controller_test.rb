require "test_helper"

class OnboardingControllerTest < ActionDispatch::IntegrationTest
  test "should get home" do
    get onboarding_home_url
    assert_response :success
  end
end
