class CreateProviders < ActiveRecord::Migration[7.0]
  def change
    create_table :providers, id: :uuid do |t|
      t.string :name, null: false
      t.integer :category
      t.string :description
      t.boolean :is_active, default: true
      t.string :logo_url

      t.timestamps
    end
  end
end
