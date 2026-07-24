class AddAcceptanceRequiredToPolicy < ActiveRecord::Migration[7.0]
  def change
    add_column :policies, :acceptance_required, :boolean, default: false
    add_column :documents, :document_type, :integer, default: 0, null: false
    add_column :documents, :approver_id, :uuid
    add_column :documents, :upload_path, :string
    rename_column :policies, :author_id, :owner_id
    rename_column :documents, :user_id, :publisher_id
    
  end
end
