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

ActiveRecord::Schema[8.0].define(version: 2025_11_19_010900) do
  create_table "character_classes", force: :cascade do |t|
    t.string "name", null: false
    t.string "specialization"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "characters", force: :cascade do |t|
    t.string "name", null: false
    t.integer "level", default: 1, null: false
    t.string "race"
    t.integer "character_class_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_class_id"], name: "index_characters_on_character_class_id"
  end

  create_table "dungeon_runs", force: :cascade do |t|
    t.integer "character_id", null: false
    t.integer "dungeon_id", null: false
    t.datetime "completed_at"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id", "dungeon_id"], name: "index_dungeon_runs_on_character_id_and_dungeon_id"
    t.index ["character_id"], name: "index_dungeon_runs_on_character_id"
    t.index ["dungeon_id"], name: "index_dungeon_runs_on_dungeon_id"
  end

  create_table "dungeons", force: :cascade do |t|
    t.string "name", null: false
    t.integer "level_requirement", default: 1
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "items", force: :cascade do |t|
    t.string "name", null: false
    t.string "slot"
    t.string "rarity"
    t.integer "character_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["character_id"], name: "index_items_on_character_id"
  end

  add_foreign_key "characters", "character_classes"
  add_foreign_key "dungeon_runs", "characters"
  add_foreign_key "dungeon_runs", "dungeons"
  add_foreign_key "items", "characters"
end
