class ApplicationController < ActionController::Base

    before_action :authenticate_user!

    private
    def determine_user_type
      current_user.role
    end

  def redirect_based_on_user_type
    user_type = determine_user_type
    if current_user && user_type === "employee"
        redirect_to employee_journey_path
    else
      redirect_to home_path
    end
  end

end
