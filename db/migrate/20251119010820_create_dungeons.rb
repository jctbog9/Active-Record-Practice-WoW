class CreateDungeons < ActiveRecord::Migration[8.0]
  def change
    create_table :dungeons do |t|
      t.string :name, null: false
      t.integer :level_requirement, default: 1

      t.timestamps
    end
  end
end
