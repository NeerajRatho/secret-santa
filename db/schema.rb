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

ActiveRecord::Schema[8.1].define(version: 2026_01_27_050854) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "employees", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "secret_santa_assignments", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.bigint "employee_id", null: false
    t.bigint "secret_child_id", null: false
    t.datetime "updated_at", null: false
    t.integer "year", null: false
    t.index ["employee_id"], name: "index_secret_santa_assignments_on_employee_id"
    t.index ["secret_child_id"], name: "index_secret_santa_assignments_on_secret_child_id"
  end

  add_foreign_key "secret_santa_assignments", "employees"
  add_foreign_key "secret_santa_assignments", "employees", column: "secret_child_id"
end
