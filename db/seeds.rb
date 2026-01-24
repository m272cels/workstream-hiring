puts "Seeding organizations..."

organizations = [
  {
    name: "Burger Bros Franchise",
    industry: "Quick Service Restaurant",
    description: "Multi-unit burger franchise focused on high-volume hiring."
  },
  {
    name: "Luna Market Group",
    industry: "Grocery Retail",
    description: "Regional grocery operator with hourly roles across multiple locations."
  },
  {
    name: "Pacific Grounds Coffee",
    industry: "Hospitality",
    description: "Boutique coffee chain with seasonal and part-time staffing needs."
  }
]

organizations.each do |attrs|
  organization = Organization.find_or_create_by!(name: attrs[:name])
  organization.update!(attrs)
end

puts "Seeded #{Organization.count} organizations."
