class AddEmployeeTypeToUser < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :employment_type, :integer, default: 0
  end
end
