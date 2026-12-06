# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require "json"
require "open-uri"

Bookmark.destroy_all
List.destroy_all
Movie.destroy_all

api_url = "https://tmdb.lewagon.com/movie/top_rated"
serialized_response = URI.parse(api_url).read
response = JSON.parse(serialized_response)
datas = response["results"]

datas.each do |movie|
  poster_url = "https://image.tmdb.org/t/p/w500/#{movie["poster_path"]}"
  Movie.create(title: movie["title"], overview: movie["overview"], poster_url: poster_url, rating: movie["vote_average"])
end
