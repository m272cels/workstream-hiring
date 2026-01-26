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

ActiveRecord::Schema[8.1].define(version: 2026_01_25_193000) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "hiring_flows", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.boolean "default", default: false, null: false
    t.text "description"
    t.string "name", null: false
    t.bigint "organization_id", null: false
    t.datetime "updated_at", null: false
    t.index ["organization_id"], name: "index_hiring_flows_on_organization_id"
  end

  create_table "hiring_stages", force: :cascade do |t|
    t.jsonb "automation_rules", default: {}, null: false
    t.datetime "created_at", null: false
    t.text "description"
    t.bigint "hiring_flow_id", null: false
    t.string "name", null: false
    t.bigint "organization_id", null: false
    t.integer "position", null: false
    t.string "stage_type"
    t.datetime "updated_at", null: false
    t.index ["hiring_flow_id"], name: "index_hiring_stages_on_hiring_flow_id"
    t.index ["organization_id"], name: "index_hiring_stages_on_organization_id"
    t.index ["position"], name: "index_hiring_stages_on_position"
  end

  create_table "jobs", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "employment_type", default: "full_time", null: false
    t.bigint "hiring_flow_id", null: false
    t.bigint "location_id", null: false
    t.bigint "organization_id", null: false
    t.decimal "pay_rate_max", precision: 8, scale: 2
    t.decimal "pay_rate_min", precision: 8, scale: 2
    t.integer "positions_available", default: 1, null: false
    t.string "status", default: "draft", null: false
    t.string "title", null: false
    t.datetime "updated_at", null: false
    t.index ["hiring_flow_id"], name: "index_jobs_on_hiring_flow_id"
    t.index ["location_id"], name: "index_jobs_on_location_id"
    t.index ["organization_id"], name: "index_jobs_on_organization_id"
    t.index ["status"], name: "index_jobs_on_status"
  end

  create_table "locations", force: :cascade do |t|
    t.boolean "active", default: true, null: false
    t.string "address"
    t.string "city"
    t.datetime "created_at", null: false
    t.string "name", null: false
    t.bigint "organization_id", null: false
    t.string "phone"
    t.string "state"
    t.datetime "updated_at", null: false
    t.string "zip_code"
    t.index ["active"], name: "index_locations_on_active"
    t.index ["organization_id"], name: "index_locations_on_organization_id"
  end

  create_table "organizations", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.text "description"
    t.string "industry"
    t.string "name"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "hiring_flows", "organizations"
  add_foreign_key "hiring_stages", "hiring_flows"
  add_foreign_key "hiring_stages", "organizations"
  add_foreign_key "jobs", "hiring_flows"
  add_foreign_key "jobs", "locations"
  add_foreign_key "jobs", "organizations"
  add_foreign_key "locations", "organizations"
end
