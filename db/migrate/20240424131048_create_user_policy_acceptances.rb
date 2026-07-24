class CreateUserPolicyAcceptances < ActiveRecord::Migration[7.0]
  def change
    create_table :accepted_policies, id: :uuid do |t|
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.references :document, null: false, foreign_key: true, type: :uuid
      t.datetime :accepted_at
      t.timestamps

      t.index [:user_id, :document_id], unique: true
    end
  end
end
