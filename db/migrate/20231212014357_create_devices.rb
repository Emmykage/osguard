class CreateDevices < ActiveRecord::Migration[7.0]
  def change
    create_table :devices, id: :uuid do |t|
      t.references :user, foreign_key: true, type: :uuid
      t.string :device_id
      t.integer :os_name
      t.string :os_version
      t.boolean :strong_password
      t.boolean :antivirus_installed
      t.boolean :disk_encrypted
      t.boolean :screenlock_set
      t.string :source
      t.timestamp :last_checked

      t.timestamps
    end
  end
end
