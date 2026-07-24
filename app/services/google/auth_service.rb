require 'google/api_client/client_secrets'
require 'googleauth/stores/redis_token_store'
module Google
  class AuthService
    CALLBACK_URI = 'http://localhost:3000/integrations/google/callback'
    SCOPE = ['https://www.googleapis.com/auth/admin.directory.user.readonly']

    def initialize
      @client_id = Google::Auth::ClientId.new(ENV['GOOGLE_CLIENT_ID'], ENV['GOOGLE_SECRET'])
      @provider_id = Provider.find_by(name: 'google').id
      @token_store = Google::Auth::Stores::RedisTokenStore.new(redis: Redis.new)
      @authorizer = Google::Auth::UserAuthorizer.new(@client_id, SCOPE, @token_store, CALLBACK_URI )
    end

    def authorize_url
      @authorizer.get_authorization_url(scope: SCOPE)
    end

    def get_credentials(code)
      @authorizer.get_and_store_credentials_from_code(user_id: @provider_id, code: code, base_url: CALLBACK_URI)
    end
  end
end