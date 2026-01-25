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

puts "Seeding locations..."

location_seed_data = {
  "Burger Bros Franchise" => [
    {
      name: "Downtown",
      address: "123 Market Street",
      city: "San Francisco",
      state: "CA",
      zip_code: "94105",
      phone: "415-555-0199"
    },
    {
      name: "West Side",
      address: "455 Oak Avenue",
      city: "Oakland",
      state: "CA",
      zip_code: "94607",
      phone: "510-555-0188"
    },
    {
      name: "Airport",
      address: "1 Terminal Drive",
      city: "San Bruno",
      state: "CA",
      zip_code: "94066",
      phone: "650-555-0144"
    }
  ],
  "Luna Market Group" => [
    {
      name: "Mission",
      address: "901 Valencia Street",
      city: "San Francisco",
      state: "CA",
      zip_code: "94110",
      phone: "415-555-0131"
    },
    {
      name: "Marina",
      address: "2200 Lombard Street",
      city: "San Francisco",
      state: "CA",
      zip_code: "94123",
      phone: "415-555-0122"
    }
  ],
  "Pacific Grounds Coffee" => [
    {
      name: "North Beach",
      address: "1020 Columbus Avenue",
      city: "San Francisco",
      state: "CA",
      zip_code: "94133",
      phone: "415-555-0177"
    },
    {
      name: "Sunset",
      address: "1700 Irving Street",
      city: "San Francisco",
      state: "CA",
      zip_code: "94122",
      phone: "415-555-0166"
    }
  ]
}

location_seed_data.each do |org_name, locations|
  organization = Organization.find_by(name: org_name)
  next unless organization

  locations.each do |attrs|
    location = organization.locations.find_or_create_by!(name: attrs[:name])
    location.update!(attrs)
  end
end

puts "Seeded #{Location.count} locations."
