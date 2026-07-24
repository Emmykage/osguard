class OnboardingController < ApplicationController
  def home
    @preferences = Preference.first
    @users = User.all
    @policies = Policy.where(name: ["Information Security Policy", "Code of Conduct Policy", "Privacy Policy", "Access Control Policy"])
  end
end
