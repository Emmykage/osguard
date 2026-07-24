class Integrations::GoogleController < ApplicationController
  def new
    service = Google::AuthService.new
    redirect_to service.authorize_url, allow_other_host: true
  end

  def callback
    service = Google::AuthService.new
    credentials = service.get_credentials(params[:code])
    access_token = credentials.fetch_access_token!
    
    integration = Integration.find_by(name: "google_oauth2")   
    integration.update(token: credentials.access_token, last_refreshed_at: Time.now)
   
    begin
      workspace = Google::DirectoryService.new(integration)
      users = workspace.get_users
      users = users.users.to_json
      ImportUsersJob.perform_later('Google',users)
      redirect_to integrations_path, notice: "Connection to Google successful!"
    rescue Google::IntegrationError => e
      Rails.logger.error(e.message)
      redirect_to integrations_path, flash: { error: e.message }
    end
  end
  
end
