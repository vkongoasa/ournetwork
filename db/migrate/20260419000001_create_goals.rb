class CreateGoals < ActiveRecord::Migration[7.1]
  def change
    create_table :goals do |t|
      t.references :user, null: false, foreign_key: true
      t.string  :category, null: false  # fitness, food, sleep
      t.string  :title, null: false
      t.string  :description
      t.decimal :target_value, precision: 8, scale: 2
      t.string  :unit
      t.string  :period, default: 'weekly'  # daily, weekly, monthly
      t.boolean :active, default: true

      t.timestamps
    end
  end
end
