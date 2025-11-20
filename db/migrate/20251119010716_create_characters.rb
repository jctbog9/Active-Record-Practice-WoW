class CreateCharacters < ActiveRecord::Migration[8.0]
  def change
    create_table :characters do |t|
      t.string :name, null: false
      t.integer :level, null: false, default: 1
      t.string :race

      t.references :character_class, null: false, foreign_key: true

      t.timestamps
    end
  end
end
