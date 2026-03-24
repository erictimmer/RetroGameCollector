json.extract! game, :id, :title, :console, :genre, :developer, :publisher, :release_year, :region, :condition, :completeness, :price_paid, :estimated_value, :description, :personal_notes, :serial_number, :rating, :acquired_on, :created_at, :updated_at
json.url game_url(game, format: :json)
