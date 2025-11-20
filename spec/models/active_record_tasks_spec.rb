require "rails_helper"
require_relative "../../lib/active_record_tasks"

RSpec.describe ActiveRecordTasks, type: :model do
  describe "Basic Lookups" do
    it "finds Gronk" do
      expect(ActiveRecordTasks.find_gronk.name).to eq("Gronk")
    end

    it "returns high level characters" do
      expect(ActiveRecordTasks.high_level_characters.all? { |c| c.level >= 50 }).to be true
    end

    it "returns Frost mages" do
      names = ActiveRecordTasks.find_frost_mages.map(&:name)
      expect(names).to include("Lyriana", "Maelrin")
    end

    it "returns epic items" do
      expect(ActiveRecordTasks.epic_items.pluck(:rarity).uniq).to eq(["Epic"])
    end

    it "returns Wailing Caverns dungeon" do
      expect(ActiveRecordTasks.wailing_caverns.name).to eq("Wailing Caverns")
    end
  end

  describe "Associations" do
    it "returns Shadowleaf's items" do
      names = ActiveRecordTasks.shadowleaf_items.map(&:name)
      expect(names).to include("Shadowstrike")
    end

    it "returns Warrior characters" do
      names = ActiveRecordTasks.warrior_characters.map(&:name)
      expect(names).to include("Gronk", "Steelmaw")
    end

    it "returns Lyriana's class" do
      expect(ActiveRecordTasks.lyriana_class.specialization).to eq("Frost")
    end

    it "returns items for a given character" do
      names = ActiveRecordTasks.items_for_character("Gronk").pluck(:name)
      expect(names).to include("Axe of Trials")
    end
  end

  describe "Has-Many-Through / Joins" do
    it "returns dungeons Gronk completed" do
      names = ActiveRecordTasks.dungeons_gronk_completed.pluck(:name)
      expect(names).to include("Deadmines", "Wailing Caverns")
    end

    it "returns characters in Blackrock Depths" do
      names = ActiveRecordTasks.characters_in_blackrock.map(&:name)
      expect(names).to include("Shadowleaf", "Maelrin")
    end

    it "returns characters with 3+ runs" do
      names = ActiveRecordTasks.characters_with_3_or_more_runs.map(&:name)
      expect(names).to include("Shadowleaf")
    end

    it "returns characters without runs" do
      names = ActiveRecordTasks.characters_without_runs.map(&:name)
      expect(names).to include("Steelmaw")
    end
  end

  describe "Advanced / Bonus" do
    it "returns top 5 highest-level characters" do
      levels = ActiveRecordTasks.top_5_highest_level.pluck(:level)
      expect(levels).to eq(levels.sort.reverse)
    end

    it "returns legendary item owners" do
      names = ActiveRecordTasks.legendary_owners.map(&:name)
      expect(names).to include("Shadowleaf")
    end

    it "returns dungeons completed by Frost mages" do
      names = ActiveRecordTasks.dungeons_completed_by_frost_mages.map(&:name)
      expect(names).to include("Scarlet Monastery", "Deadmines", "Blackrock Depths")
    end
  end
end
