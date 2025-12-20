# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

puts "Seeding database..."

# Initialize statistics with seed values
puts "Creating initial statistics..."

Statistic.find_or_create_by!(key: "total_requests") do |stat|
  stat.value = 10
  puts "  - total_requests: 10 (seed value)"
end

Statistic.find_or_create_by!(key: "pdf_downloads") do |stat|
  stat.value = 6
  puts "  - pdf_downloads: 6 (seed value)"
end

Statistic.find_or_create_by!(key: "printed_stickers") do |stat|
  stat.value = 4
  puts "  - printed_stickers: 4 (seed value)"
end

# Initialize site settings
puts "Creating site settings..."

SiteSetting.find_or_create_by!(key: "default_country") do |setting|
  setting.value = "CA"
  puts "  - default_country: CA"
end

SiteSetting.find_or_create_by!(key: "site_name") do |setting|
  setting.value = "No Junk Mail"
  puts "  - site_name: No Junk Mail"
end

SiteSetting.find_or_create_by!(key: "contact_email") do |setting|
  setting.value = "no-junk-mail@uncommercial.ca"
  puts "  - contact_email: no-junk-mail@uncommercial.ca"
end

puts "Seeding complete!"
puts ""
puts "Current statistics:"
puts "  Total requests: #{Statistic.get(:total_requests)}"
puts "  PDF downloads: #{Statistic.get(:pdf_downloads)}"
puts "  Printed stickers: #{Statistic.get(:printed_stickers)}"
puts "  CO2 saved: #{Statistic.calculate_co2_saved}kg"
