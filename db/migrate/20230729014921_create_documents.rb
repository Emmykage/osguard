class CreateDocuments < ActiveRecord::Migration[7.0]
  def change
    create_table :documents, id: :uuid do |t|
      t.integer :version
      t.references :user, null: false, foreign_key: true, type: :uuid
      t.integer :status, default: 0
      t.datetime :date_published

      t.timestamps
    end
  end
end
