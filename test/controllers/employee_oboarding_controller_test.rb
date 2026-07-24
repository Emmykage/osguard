require "test_helper"

class EmployeeOboardingControllerTest < ActionDispatch::IntegrationTest
  test "should get sign_in" do
    get employee_oboarding_sign_in_url
    assert_response :success
  end

  test "should get get_started" do
    get employee_oboarding_get_started_url
    assert_response :success
  end
end
