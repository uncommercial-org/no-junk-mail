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

ActiveRecord::Schema[8.0].define(version: 2025_11_29_081509) do
  create_table "site_settings", force: :cascade do |t|
    t.string "key", null: false
    t.string "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_site_settings_on_key", unique: true
  end

  create_table "statistics", force: :cascade do |t|
    t.string "key", null: false
    t.integer "value", limit: 8, default: 0, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["key"], name: "index_statistics_on_key", unique: true
  end

  create_table "sticker_requests", force: :cascade do |t|
    t.string "request_type", null: false
    t.string "email"
    t.string "name"
    t.string "address_line1"
    t.string "address_line2"
    t.string "city"
    t.string "postal_code"
    t.string "province"
    t.integer "quantity", default: 1, null: false
    t.string "status", default: "pending", null: false
    t.string "ip_address"
    t.float "recaptcha_score"
    t.boolean "pii_deleted", default: false, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["created_at"], name: "index_sticker_requests_on_created_at"
    t.index ["ip_address"], name: "index_sticker_requests_on_ip_address"
    t.index ["request_type"], name: "index_sticker_requests_on_request_type"
    t.index ["status"], name: "index_sticker_requests_on_status"
  end
end
