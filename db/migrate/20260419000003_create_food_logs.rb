class CreateFoodLogs < ActiveRecord::Migration[7.1]
  def change
    create_table :food_logs do |t|
      t.references :user, null: false, foreign_key: true
      t.date    :logged_date, null: false
      t.string  :meal_type    # breakfast, lunch, dinner, snack
      t.string  :description, null: false
      t.integer :calories
      t.decimal :protein_g, precision: 6, scale: 1
      t.decimal :carbs_g,   precision: 6, scale: 1
      t.decimal :fat_g,     precision: 6, scale: 1
      t.text    :notes

      t.timestamps
    end
    add_index :food_logs, [:user_id, :logged_date]
  end
end
