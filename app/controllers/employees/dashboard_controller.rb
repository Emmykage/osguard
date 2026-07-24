class Employees::DashboardController < ApplicationController
  def index
    @policies = current_user.list_signed_policies
  end
end