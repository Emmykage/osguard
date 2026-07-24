class CreateIntegrations < ActiveRecord::Migration[7.0]
    def change
      create_table :integrations, id: :uuid do |t|
        t.string :name, null: false
        t.references :provider, null: false, foreign_key: true, type: :uuid
        t.string :token
        t.string :refresh_token
        t.string :api_key
        t.string :api_secret
        t.string :uid
        t.boolean :is_active, default: true
        t.jsonb :config, default: '{}'
        t.datetime :date_connected
        t.datetime :last_refreshed_at
  
        t.timestamps
      end
    end
  end
  