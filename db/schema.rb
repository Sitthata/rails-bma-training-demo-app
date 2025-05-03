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

ActiveRecord::Schema[8.0].define(version: 2025_05_03_062919) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "course_categories", force: :cascade do |t|
    t.string "name_th"
    t.string "name_en"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "courses", force: :cascade do |t|
    t.string "code"
    t.string "name_th"
    t.string "name_en"
    t.integer "total_hours"
    t.decimal "total_credits"
    t.bigint "course_category_id", null: false
    t.bigint "field_of_study_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_category_id"], name: "index_courses_on_course_category_id"
    t.index ["field_of_study_id"], name: "index_courses_on_field_of_study_id"
  end

  create_table "field_of_studies", force: :cascade do |t|
    t.string "name_th"
    t.string "name_en"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "subjects", force: :cascade do |t|
    t.string "name"
    t.string "code"
    t.integer "hours"
    t.decimal "credits"
    t.bigint "course_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["course_id"], name: "index_subjects_on_course_id"
  end

  create_table "users", id: :serial, force: :cascade do |t|
    t.string "name", limit: 100
    t.string "email", limit: 100, null: false
    t.datetime "created_at", precision: nil, default: -> { "CURRENT_TIMESTAMP" }

    t.unique_constraint ["email"], name: "users_email_key"
  end

  add_foreign_key "courses", "course_categories"
  add_foreign_key "courses", "field_of_studies"
  add_foreign_key "subjects", "courses"
end
