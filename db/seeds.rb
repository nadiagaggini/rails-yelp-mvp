# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Cleaning database..."
Review.destroy_all
Restaurant.destroy_all

puts "Creating 5 restaurants..."

Restaurant.create!(
  name: "Epicure",
  address: "Paris",
  phone_number: "0102030405",
  category: "french"
)

Restaurant.create!(
  name: "Sushi Shop",
  address: "Lyon",
  phone_number: "0607080910",
  category: "japanese"
)

Restaurant.create!(
  name: "Pasta Basta",
  address: "Rome",
  phone_number: "0203040506",
  category: "italian"
)

Restaurant.create!(
  name: "Dragon Wok",
  address: "Shanghai",
  phone_number: "0304050607",
  category: "chinese"
)

Restaurant.create!(
  name: "Brussels House",
  address: "Brussels",
  phone_number: "0405060708",
  category: "belgian"
)

puts "#{Restaurant.count} restaurants created!"