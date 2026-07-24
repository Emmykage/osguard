class ImportUsersJob < ApplicationJob
  queue_as :default


  def perform(file, import_method)
    userlist = Users::ImportFromFile.new(file, import_method)
    userlist.call
  end
  
end


