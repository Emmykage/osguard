class AddUserRelationshipToPolicies < ActiveRecord::Migration[7.0]
  def change
    add_reference :policies, :author, foreign_key: { to_table: :users }, null: false, type: :uuid
  end
end
