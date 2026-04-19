class CreateSleepLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :sleep_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.date    :logged_date, null: false
      t.time    :bedtime
      t.time    :wake_time
      t.decimal :duration_hours, precision: 4, scale: 2
      t.integer :quality           # 1-5 rating
      t.text    :notes

      t.timestamps
    end
    add_index :sleep_logs, [:user_id, :logged_date], unique: true
  end
end
