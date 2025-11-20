class DungeonRun < ApplicationRecord
    belongs_to :character
    belongs_to :dungeon
end
