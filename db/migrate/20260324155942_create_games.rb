class CreateGames < ActiveRecord::Migration[8.1]
  def change
    create_table :games do |t|
      t.string :title
      t.string :console
      t.string :genre
      t.string :developer
      t.string :publisher
      t.integer :release_year
      t.string :region
      t.string :condition
      t.string :completeness
      t.decimal :price_paid
      t.decimal :estimated_value
      t.text :description
      t.text :personal_notes
      t.string :serial_number
      t.string :rating
      t.date :acquired_on

      t.timestamps
    end
  end
end
