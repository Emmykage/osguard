require 'google/apis/admin_directory_v1'
require 'googleauth'


    class GetUsers
      #Directory = Google::Apis::AdminDirectoryV1 # Alias the module
      
      # Initialize the service
      def initialize(token)
        @service = Google::Apis::AdminDirectoryV1::DirectoryService.new
        @service.authorization = token
      end
      
      # Method to get users
      def call
        # You might need to handle pagination if you have a lot of users
        response = @service.list_users(max_results: 10, order_by: 'email')
        response.users # This will be an array of Google::Apis::AdminDirectoryV1::User objects
      end
      
      # Handle errors gracefully (you may need to expand on this)
      def self.call(token)
        new(token).call
      rescue Google::Apis::Error => e
        puts "Google API Error: #{e.message}"
        nil
      end
    end

