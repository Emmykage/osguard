require 'roo'
module Users
    class ImportExcel
        attr_reader :successful, :failed
        def initialize(temp_file)
            @temp_file = temp_file
            @successful = 0
            @failed = 0
        end

        def call
            spreadsheet = Roo::Spreadsheet.open(@temp_file)
            header = spreadsheet.row(1)
            (2..spreadsheet.last_row).each do |i|
                row = Hash[[header, spreadsheet.row(i)].transpose]
                row = row.transform_keys { |key| key.gsub(' ', '_').to_sym }
                
                user_hash = {
                    email: row[:email] || row[:email_address],
                    first_name: row[:first_name] || row[:first] || row[:firstname],
                    last_name: row[:last_name] || row[:last] || row[:lastname] || row[:surname],
                    onboarding_date: row[:start_date] || row[:date_added] || row[:created_at] || row[:onboarding_date]
                }

                user = User.find_by(email: user_hash[:email])

                if user.nil?
                    User.invite!(user_hash)
                    @successful += 1
                else
                    @failed += 1
                end
            end

            File.delete(temp_file) if File.exist?(temp_file)
        end
    end
end