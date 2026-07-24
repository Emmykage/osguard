class ConvertVersionsObjectToJson < ActiveRecord::Migration[7.0]
  def change
      change_column :versions, :object, 'jsonb USING object::jsonb'
  end
end
