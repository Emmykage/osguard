class CreateVendors < ActiveRecord::Migration[7.0]
  def change
    create_table :vendors, id: :uuid do |t|
      t.string :name
      t.text :description
      t.string :website
      t.references :account_owner, foreign_key: { to_table: :users }, type: :uuid
      t.jsonb :data_classification, default: '{}', null: false
      t.integer :auth_type, default: 0
      t.integer :risk, default: 1
      t.datetime :engagement_date
      t.datetime :last_review_date
      t.boolean :is_active, default: true
    
      t.timestamps
    end
  end
end
