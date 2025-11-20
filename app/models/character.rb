class Character < ApplicationRecord
    belongs_to :character_class
    has_many :items
    has_many :dungeon_runs
    has_many :dungeons, through: :runs
end
