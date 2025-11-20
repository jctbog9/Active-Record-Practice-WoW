# --- Clear Existing Data ---
DungeonRun.destroy_all
Item.destroy_all
Character.destroy_all
Dungeon.destroy_all
CharacterClass.destroy_all

# --- Create Character Classes ---
warrior = CharacterClass.create!(name: "Warrior", specialization: "Fury")
mage    = CharacterClass.create!(name: "Mage", specialization: "Frost")
rogue   = CharacterClass.create!(name: "Rogue", specialization: "Assassination")
druid   = CharacterClass.create!(name: "Druid", specialization: "Restoration")

# --- Create Characters ---
gronk       = Character.create!(name: "Gronk", level: 25, race: "Orc",        character_class: warrior)
shadowleaf  = Character.create!(name: "Shadowleaf", level: 60, race: "Night Elf", character_class: rogue)
lyriana     = Character.create!(name: "Lyriana", level: 42, race: "Human",     character_class: mage)
thornbloom  = Character.create!(name: "Thornbloom", level: 33, race: "Tauren",  character_class: druid)
maelrin     = Character.create!(name: "Maelrin", level: 58, race: "Gnome",      character_class: mage)
steelmaw    = Character.create!(name: "Steelmaw", level: 15, race: "Dwarf",     character_class: warrior)

# --- Create Items ---
Item.create!([
  # Gronk
  { name: "Axe of Trials",      slot: "Weapon", rarity: "Rare",       character: gronk },
  { name: "Orcish Battleplate", slot: "Chest",  rarity: "Common",     character: gronk },

  # Shadowleaf
  { name: "Shadowstrike",       slot: "Weapon", rarity: "Epic",       character: shadowleaf },
  { name: "Silent Boots",       slot: "Feet",   rarity: "Rare",       character: shadowleaf },
  { name: "Cloak of Shadows",   slot: "Back",   rarity: "Legendary",  character: shadowleaf },

  # Lyriana
  { name: "Frostbinder Staff",  slot: "Weapon", rarity: "Rare",       character: lyriana },
  { name: "Icewoven Robe",      slot: "Chest",  rarity: "Common",     character: lyriana },

  # Thornbloom
  { name: "Branch of Life",     slot: "Weapon", rarity: "Rare",       character: thornbloom },
  { name: "Druidstone Pendant", slot: "Neck",   rarity: "Epic",       character: thornbloom },

  # Maelrin
  { name: "Gnomish Gizmo",      slot: "Trinket", rarity: "Common",    character: maelrin },
  { name: "Headband of Sparks", slot: "Head",    rarity: "Rare",      character: maelrin },

  # Steelmaw
  { name: "Beginner's Hammer",  slot: "Weapon", rarity: "Common",     character: steelmaw }
])

# --- Create Dungeons ---
deadmines     = Dungeon.create!(name: "Deadmines", level_requirement: 15)
blackrock     = Dungeon.create!(name: "Blackrock Depths", level_requirement: 48)
scarlet       = Dungeon.create!(name: "Scarlet Monastery", level_requirement: 26)
wailing       = Dungeon.create!(name: "Wailing Caverns", level_requirement: 17)

# --- Create Dungeon Runs ---
DungeonRun.create!([
  # Gronk
  { character: gronk,      dungeon: deadmines, completed_at: 2.days.ago },
  { character: gronk,      dungeon: wailing,   completed_at: 5.days.ago },

  # Shadowleaf
  { character: shadowleaf, dungeon: blackrock, completed_at: 1.day.ago },
  { character: shadowleaf, dungeon: scarlet,   completed_at: 4.days.ago },
  { character: shadowleaf, dungeon: deadmines, completed_at: 10.days.ago },

  # Lyriana
  { character: lyriana,    dungeon: scarlet,   completed_at: 3.days.ago },

  # Thornbloom
  { character: thornbloom, dungeon: wailing,   completed_at: 8.days.ago },

  # Maelrin
  { character: maelrin,    dungeon: deadmines, completed_at: 6.days.ago },
  { character: maelrin,    dungeon: blackrock, completed_at: 12.days.ago },

  # Steelmaw — no runs
])

puts "Seed data loaded successfully!"
