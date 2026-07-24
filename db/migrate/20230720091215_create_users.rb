class CreateUsers < ActiveRecord::Migration[7.0]
  def change
    create_table :users, id: :uuid do |t|
      t.string :first_name
      t.string :last_name
      t.string :email
      t.integer :status, default: 0
      t.integer :role, default: 0

      t.timestamps
    end
  end
end
