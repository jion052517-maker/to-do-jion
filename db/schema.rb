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

ActiveRecord::Schema[8.1].define(version: 2026_12_13_195000) do
  create_table "diaries", force: :cascade do |t|
    t.integer "user_id", null: false
    t.date "date"
    t.string "title"
    t.text "body"
    t.text "good"
    t.text "bad"
    t.text "improve"
    t.text "learned"
    t.text "tomorrow"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "kind", default: "basic", null: false
    t.string "thanks1"
    t.string "thanks2"
    t.string "thanks3"
    t.integer "diary_template_id"
    t.json "answers"
    t.index ["diary_template_id"], name: "index_diaries_on_diary_template_id"
    t.index ["user_id"], name: "index_diaries_on_user_id"
  end

  create_table "diary_templates", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "name", null: false
    t.text "item_names"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_diary_templates_on_user_id"
  end

  create_table "goals", force: :cascade do |t|
    t.integer "user_id", null: false
    t.text "week"
    t.text "month"
    t.text "year"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_goals_on_user_id"
  end

  create_table "habit_checks", force: :cascade do |t|
    t.integer "habit_id", null: false
    t.date "date", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["habit_id", "date"], name: "index_habit_checks_on_habit_id_and_date", unique: true
    t.index ["habit_id"], name: "index_habit_checks_on_habit_id"
  end

  create_table "habits", force: :cascade do |t|
    t.integer "user_id", null: false
    t.string "name", null: false
    t.date "month", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id", "month"], name: "index_habits_on_user_id_and_month"
    t.index ["user_id"], name: "index_habits_on_user_id"
  end

  create_table "memos", force: :cascade do |t|
    t.integer "user_id", null: false
    t.date "date"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_memos_on_user_id"
  end

  create_table "tweets", force: :cascade do |t|
    t.string "goal"
    t.datetime "date"
    t.integer "time"
    t.text "memo"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.integer "user_id"
    t.datetime "start_time"
    t.integer "overall"
    t.boolean "done", default: false, null: false
    t.index ["user_id"], name: "index_tweets_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.datetime "remember_created_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.string "name"
    t.text "profile"
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
  end

  add_foreign_key "diaries", "diary_templates"
  add_foreign_key "diaries", "users"
  add_foreign_key "diary_templates", "users"
  add_foreign_key "goals", "users"
  add_foreign_key "habit_checks", "habits"
  add_foreign_key "habits", "users"
  add_foreign_key "memos", "users"
  add_foreign_key "tweets", "users"
end
