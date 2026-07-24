class ChangeDocumentUploadPathToFile < ActiveRecord::Migration[7.0]
  def change
    rename_column :documents, :upload_path, :file
  end
end
