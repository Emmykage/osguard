module Google
    class DirectoryService
        def initialize(params)
            @token = params.token
        end

        def get_users
            service = Google::Apis::AdminDirectoryV1::DirectoryService.new
            service.authorization = @token
            begin
                service.list_users(customer: "my_customer", max_results: 10)
            rescue Google::Apis::ClientError => e
                error_message = "There was a problem retrieving users from Google Directory, ensure you have admin permissions for your organization."
                raise IntegrationError.new(error_message, cause: e)
            end
        end
    end

    class IntegrationError < StandardError
        def initialize(message, cause: nil)
            super(message)
            @cause = cause
        end

        def cause
            @cause
        end
    end
end
