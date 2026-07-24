class UpdatepapertrailversiontoJson < ActiveRecord::Migration[7.0]
  def change
    remove_column :versions, :object
    add_column :versions, :object, :jsonb
  end
end
