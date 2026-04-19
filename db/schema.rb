# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2026_04_19_000004) do
  create_table "fitness_logs", force: :cascade do |t|
    t.integer "user_id", null: false
    t.date "logged_date", null: false
    t.string "workout_type"
    t.integer "duration_minutes"
    t.integer "calories_burned"
    t.integer "steps"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "logged_date"], name: "index_fitness_logs_on_user_id_and_logged_date"
    t.index ["user_id"], name: "index_fitness_logs_on_user_id"
  end

  create_table "food_logs", force: :cascade do |t|
    t.integer "user_id", null: false
    t.date "logged_date", null: false
    t.string "meal_type"
    t.string "description", null: false
    t.integer "calories"
    t.decimal "protein_g", precision: 6, scale: 1
    t.decimal "carbs_g", precision: 6, scale: 1
    t.decimal "fat_g", precision: 6, scale: 1
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "logged_date"], name: "index_food_logs_on_user_id_and_logged_date"
    t.index ["user_id"], name: "index_food_logs_on_user_id"
  end

  create_table "goals", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "category", null: false
    t.string "title", null: false
    t.string "description"
    t.decimal "target_value", precision: 8, scale: 2
    t.string "unit"
    t.string "period", default: "weekly"
    t.boolean "active", default: true
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_goals_on_user_id"
  end

  create_table "sleep_logs", force: :cascade do |t|
    t.integer "user_id", null: false
    t.date "logged_date", null: false
    t.time "bedtime"
    t.time "wake_time"
    t.decimal "duration_hours", precision: 4, scale: 2
    t.integer "quality"
    t.text "notes"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "logged_date"], name: "index_sleep_logs_on_user_id_and_logged_date", unique: true
    t.index ["user_id"], name: "index_sleep_logs_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "first_name"
    t.string "last_name"
    t.string "username"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.integer "sign_in_count", default: 0, null: false
    t.datetime "current_sign_in_at"
    t.datetime "last_sign_in_at"
    t.string "current_sign_in_ip"
    t.string "last_sign_in_ip"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "fitness_logs", "users"
  add_foreign_key "food_logs", "users"
  add_foreign_key "goals", "users"
  add_foreign_key "sleep_logs", "users"
end
