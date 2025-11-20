class CreateItems < ActiveRecord::Migration[8.0]
  def change
    create_table :items do |t|
      t.string :name, null: false
      t.string :slot
      t.string :rarity

      t.references :character, null: false, foreign_key: true

      t.timestamps
    end
  end
end
