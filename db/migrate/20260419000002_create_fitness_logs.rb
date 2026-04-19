class CreateFitnessLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :fitness_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.date    :logged_date, null: false
      t.string  :workout_type
      t.integer :duration_minutes
      t.integer :calories_burned
      t.integer :steps
      t.text    :notes

      t.timestamps
    end
    add_index :fitness_logs, [:user_id, :logged_date]
  end
end
