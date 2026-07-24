class PreferencesController < ApplicationController
  def index
    @preference = Preference.first
  end

  def user_permissions
    @users = User.all
  end
  def notifications

  end

  def update
    @preferences = Preference.first
    if @preferences.update(preference_params)
      redirect_to preferences_path, notice: 'Preferences updated successfully.'
    else
      render :index
    end
  end

  private

  def preference_params
    params.require(:preference).permit(:organization_name, :phone, :website_url, :address, :logo_url, notifications: {})
  end

end
