class SessionsController < ApplicationController
    def new
      render :new
    end


    def create
      integration.connect
      redirect_to integrations_path, notice: integration.auth['credentials']['token']
    end

    private

    def integration
      provider_class.new(auth_hash)
    end

    def provider_class
      "Integrations::Google::Connect#{auth_hash.provider.camelize}".constantize
    end

    def auth_hash
      request.env['omniauth.auth']
    end
end
