class AddExpiredAtToIntegrationsTable < ActiveRecord::Migration[7.0]
  def change
    add_column :integrations, :expires_at, :datetime
  end
end
