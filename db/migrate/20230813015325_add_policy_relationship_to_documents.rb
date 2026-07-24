class AddPolicyRelationshipToDocuments < ActiveRecord::Migration[7.0]
  def change
    add_reference :documents, :policy, null: false, foreign_key: true, type: :uuid
    change_column_default :documents, :version, 1
  end
end
