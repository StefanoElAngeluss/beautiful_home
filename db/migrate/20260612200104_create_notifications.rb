class CreateNotifications < ActiveRecord::Migration[8.1]
  def change
    create_table :notifications do |t|
      t.references :user, null: false, foreign_key: true
      t.references :notifiable, null: true, polymorphic: true
      t.boolean :read, null: false, default: false
      t.text :message

      t.timestamps
    end

    add_index :notifications, [:user_id, :read]
  end
end
