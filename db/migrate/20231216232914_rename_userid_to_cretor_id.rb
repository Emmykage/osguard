class RenameUseridToCretorId < ActiveRecord::Migration[7.0]
  def change
     rename_column :groups, :user_id, :creator_id
  end
end
