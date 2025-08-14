class CreateMovies < ActiveRecord::Migration[7.1]
  def change
    create_table :movies do |t|
      t.string :title, null: false
      t.text :overview, null: false
      t.string :poster_url
      t.decimal :rating, precision: 3, scale: 1

      t.timestamps
    end

    add_index :movies, :title, unique: true
  end
end
