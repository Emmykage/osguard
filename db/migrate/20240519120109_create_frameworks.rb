class CreateFrameworks < ActiveRecord::Migration[7.0]
  def change
    create_table :frameworks, id: :uuid do |t|
      t.string :name
      t.text :description
      t.string :status

      t.timestamps
    end

    create_table :framework_policies, id: :uuid do |t|
      t.references :framework, null: false, foreign_key: true, type: :uuid
      t.references :policy, null: false, foreign_key: true, type: :uuid

      t.timestamps
    end

    add_column :policies, :source, :integer, default: 0, null: false
    add_column :policies, :status, :string, default: 'inactive', null: false
    add_column :policies, :published_at, :date
    add_column :policies, :activated_at, :date
    change_column_null :policies, :owner_id, true
  end
end
