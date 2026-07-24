class AddColumnsToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :onboarding_date, :datetime
    add_column :users, :offboarding_date, :datetime
    add_column :users, :in_scope, :boolean, default: true
  end
end
