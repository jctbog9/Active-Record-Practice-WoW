# ActiveRecord Tasks
# =================================
# Use the seeded WoW database. Write ActiveRecord queries for the tasks below.

class ActiveRecordTasks
  class << self
    # -----------------------------
    # Part A — Basic Lookups
    # -----------------------------
    def find_gronk
        Character.find_by(name:"Gronk")
      # Return the character named "Gronk"
    end

    def high_level_characters
      # Return all characters level 50 or above
    end

    def find_frost_mages
      # Return all characters whose class specialization is "Frost"
    end

    def epic_items
      # Return all items with rarity "Epic"
    end

    def wailing_caverns
      # Return the dungeon named "Wailing Caverns"
    end

    # -----------------------------
    # Part B — Associations
    # -----------------------------
    def shadowleaf_items
      # Return all items belonging to "Shadowleaf"
    end

    def warrior_characters
      # Return all characters in the "Warrior" class
    end

    def lyriana_class
      # Return the CharacterClass of "Lyriana"
    end

    def items_for_character(character_name)
      # Return all items for a given character name
    end

    def owner_of_ashbringer
      # Return the character who owns an item named "Ashbringer"
    end

    # -----------------------------
    # Part C — Has-Many-Through / Joins
    # -----------------------------
    def dungeons_gronk_completed
      # Return all dungeons completed by "Gronk"
    end

    def characters_in_blackrock
      # Return all characters who have completed "Blackrock Depths"
    end

    def characters_with_3_or_more_runs
      # Return characters who have completed at least 3 dungeons
    end

    def dungeon_runs_for_rogues
      # Return all DungeonRuns for characters in the Rogue class
    end

    def dungeons_for_characters_over_40
      # Return all dungeons completed by characters level 40 or above
    end

    # -----------------------------
    # Part D — Bonus / Advanced
    # -----------------------------
    def characters_without_runs
      # Return all characters who have never run a dungeon
    end

    def top_5_highest_level
      # Return the top 5 highest-level characters
    end

    def most_run_dungeon
      # Return the dungeon completed the most times
    end

    def legendary_owners
      # Return all characters who own at least one Legendary item
    end

    def dungeons_completed_by_frost_mages
      # Return all dungeons completed by characters whose class specialization is "Frost"
    end
  end
end
