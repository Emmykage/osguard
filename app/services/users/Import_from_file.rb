module Users
  class ImportFromFile
    require "csv"
        #attr_reader :successful, :failed

    def initialize(temp_file, import_method)
      @temp_file = temp_file
      @import_method = import_method
    end

    def call

      if @import_method = 'excel'
        import_excel
      elsif @import_method = 'csv'
        import_csv
      end

      ensure
      File.delete(@temp_file) if File.exist?(@temp_file)
    
    end

    private

    def import_csv
      CSV.foreach(@temp_file, headers: true, header_converters: :symbol) do |row|
        
        row = row.to_hash,
        user_hash = {
          email: row[:email] || row[:email_address],
          first_name: row[:first_name] || row[:first] || row[:firstname],
          last_name: row[:last_name] || row[:last] || row[:lastname] || row[:surname],
          onboarding_date: row[:start_date] || row[:date_added] || row[:created_at] || row[:onboarding_date]
        }
        user = User.find_by(email: user_hash[:email])
        if user.nil?
          User.invite!(user_hash)
        end
      end
    end

    def import_excel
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
          end
      end
    end

  end
end