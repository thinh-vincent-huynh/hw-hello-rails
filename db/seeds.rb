# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
movies = [
  { title: "Aladdin", rating: "G", release_date: "1992-11-25" },
  { title: "When Harry Met Sally", rating: "R", release_date: "1989-07-21" },
  { title: "The Help", rating: "PG-13", release_date: "2011-08-10" },
  { title: "Raiders of the Lost Ark", rating: "PG", release_date: "1981-06-12" }
]

movies.each do |movie|
  Movie.create!(movie)
end