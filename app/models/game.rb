class Game < ApplicationRecord
  has_one_attached :cover_art

  CONSOLES = [
    "Atari 2600", "Atari 5200", "Atari 7800", "Atari Jaguar", "Atari Lynx",
    "ColecoVision", "Commodore 64", "Famicom", "Game Boy", "Game Boy Advance",
    "Game Boy Color", "GameCube", "Genesis / Mega Drive", "Intellivision",
    "Master System", "Neo Geo", "Neo Geo Pocket Color", "NES", "Nintendo 64",
    "Nintendo DS", "Nintendo Virtual Boy", "PC Engine / TurboGrafx-16",
    "PlayStation", "PlayStation 2", "Saturn", "Sega 32X", "Sega CD",
    "Sega Dreamcast", "Sega Game Gear", "SNES", "Super Famicom",
    "WonderSwan", "WonderSwan Color", "Other"
  ].freeze

  GENRES = [
    "Action", "Action-Adventure", "Adventure", "Beat 'em Up", "Fighting",
    "Horror", "Platformer", "Puzzle", "Racing", "RPG", "Shoot 'em Up",
    "Shooter", "Simulation", "Sports", "Strategy", "Other"
  ].freeze

  REGIONS = [ "NTSC (NA)", "NTSC (JP)", "PAL", "Other" ].freeze

  CONDITIONS = [ "Mint", "Near Mint", "Very Good", "Good", "Fair", "Poor" ].freeze

  COMPLETENESS = [
    "Complete in Box (CIB)",
    "Cart / Disc Only",
    "Box Only",
    "With Manual Only",
    "Loose + Manual"
  ].freeze

  RATINGS = [ "EC", "E", "E10+", "T", "M", "AO", "RP", "Not Rated" ].freeze

  validates :title, presence: true
  validates :console, presence: true
  validates :price_paid, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :estimated_value, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :release_year, numericality: { only_integer: true, greater_than: 1970, less_than_or_equal_to: Date.current.year }, allow_nil: true
end
