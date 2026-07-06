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

ActiveRecord::Schema[8.1].define(version: 2026_07_06_092248) do
  create_table "brands", force: :cascade do |t|
    t.integer "category"
    t.string "country_of_origin"
    t.datetime "created_at", null: false
    t.string "name"
    t.datetime "updated_at", null: false
  end

  create_table "order_items", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "orders_id", null: false
    t.integer "product_id", null: false
    t.integer "quantity"
    t.integer "unit_price_cents"
    t.datetime "updated_at", null: false
    t.index ["orders_id"], name: "index_order_items_on_orders_id"
    t.index ["product_id"], name: "index_order_items_on_product_id"
  end

  create_table "orders", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.integer "status"
    t.integer "total_cents"
    t.datetime "updated_at", null: false
  end

  create_table "products", force: :cascade do |t|
    t.decimal "alcohol_by_volume"
    t.integer "brands_id", null: false
    t.datetime "created_at", null: false
    t.string "name"
    t.integer "price_cents"
    t.string "sku"
    t.integer "stock_quantity"
    t.datetime "updated_at", null: false
    t.index ["brands_id"], name: "index_products_on_brands_id"
  end

  create_table "users", force: :cascade do |t|
    t.datetime "created_at", null: false
    t.string "email"
    t.string "fullname"
    t.integer "role"
    t.datetime "updated_at", null: false
  end

  add_foreign_key "order_items", "orders", column: "orders_id"
  add_foreign_key "order_items", "products"
  add_foreign_key "products", "brands", column: "brands_id"
end
