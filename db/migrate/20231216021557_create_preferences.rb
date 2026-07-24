class CreatePreferences < ActiveRecord::Migration[7.0]
  def change
    create_table :preferences, id: :uuid do |t|
      t.string :organization_name
      t.string :phone
      t.string :website_url
      t.text :address
      t.string :logo_url
      t.jsonb :notifications, default: '{}'

      t.timestamps
    end
  end
end
