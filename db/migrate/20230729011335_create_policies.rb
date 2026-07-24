class CreatePolicies < ActiveRecord::Migration[7.0]
  def change
    create_table :policies, id: :uuid do |t|
      t.string :name
      t.text :description
      t.integer :review_period, default: 0
      t.datetime :next_review_date

      t.timestamps
    end
  end
end
