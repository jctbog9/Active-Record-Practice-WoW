class Dungeon < ApplicationRecord
    has_many :dungeon_runs
    has_many :characters, through: :runs
end
