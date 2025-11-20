class CreateDungeonRuns < ActiveRecord::Migration[8.0]
  def change
    create_table :dungeon_runs do |t|
      t.references :character, null: false, foreign_key: true
      t.references :dungeon, null: false, foreign_key: true

      t.datetime :completed_at

      t.timestamps
    end

    # Optional: Prevent duplicate runs if you want uniqueness
    add_index :dungeon_runs, [:character_id, :dungeon_id]
  end
end
