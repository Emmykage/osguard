require "application_system_test_case"

class UsersTest < ApplicationSystemTestCase
  setup do
    @user = users(:one)
  end

  test "visiting the index" do
    visit users_url
    assert_selector "h1", text: "users"
  end

  test "should create user" do
    visit users_url
    click_on "New user"

    fill_in "Email", with: @user.email
    fill_in "First name", with: @user.first_name
    fill_in "Last name", with: @user.last_name
    fill_in "Start date", with: @user.start_date
    click_on "Create user"

    assert_text "user was successfully created"
    click_on "Back"
  end

  test "should update user" do
    visit user_url(@user)
    click_on "Edit this user", match: :first

    fill_in "Email", with: @user.email
    fill_in "First name", with: @user.first_name
    fill_in "Last name", with: @user.last_name
    fill_in "Start date", with: @user.start_date
    click_on "Update user"

    assert_text "user was successfully updated"
    click_on "Back"
  end

  test "should destroy user" do
    visit user_url(@user)
    click_on "Destroy this user", match: :first

    assert_text "user was successfully destroyed"
  end
end
