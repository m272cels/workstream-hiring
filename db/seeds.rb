if Organization.exists? || Job.exists? || Candidate.exists?
  puts "Seed data already present. Skipping db:seed."
  return
end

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

puts "Seeding hiring flows..."

flow_templates = [
  {
    name: "Hourly Staff",
    description: "Standard hourly hiring pipeline.",
    default: true
  },
  {
    name: "Management",
    description: "Leadership hiring pipeline.",
    default: false
  }
]

stage_templates = HiringFlow::DEFAULT_STAGE_TEMPLATES

Organization.find_each do |organization|
  organization.hiring_flows.where.not(name: "Hourly Staff").update_all(default: false)

  flow_templates.each do |template|
    flow = organization.hiring_flows.find_or_create_by!(name: template[:name])
    flow.update!(template)

    stage_templates.each do |stage_attrs|
      stage = flow.hiring_stages.find_or_initialize_by(name: stage_attrs[:name])
      stage.assign_attributes(stage_attrs.merge(organization_id: organization.id))
      stage.save!
    end
  end
end

puts "Seeded #{HiringFlow.count} hiring flows and #{HiringStage.count} stages."

puts "Seeding jobs..."

job_seed_data = {
  "Downtown" => [
    {
      title: "Crew Member",
      description: "Serve guests during peak lunch and dinner hours.",
      status: "published",
      employment_type: "part_time",
      pay_rate_min: 17.50,
      pay_rate_max: 20.00,
      positions_available: 4,
      screening_questions: [
        { key: "availability", question: "Open availability?", expected: "yes" },
        { key: "customer_service", question: "Customer service experience?", expected: "yes" }
      ]
    },
    {
      title: "Shift Manager",
      description: "Lead a fast-paced team and manage shift operations.",
      status: "published",
      employment_type: "full_time",
      pay_rate_min: 22.00,
      pay_rate_max: 26.00,
      positions_available: 2,
      screening_questions: [
        { key: "leadership", question: "People management experience?", expected: "yes" },
        { key: "availability", question: "Open availability?", expected: "yes" }
      ]
    }
  ],
  "West Side" => [
    {
      title: "Line Cook",
      description: "Prep and execute menu items with speed and consistency.",
      status: "published",
      employment_type: "full_time",
      pay_rate_min: 19.00,
      pay_rate_max: 23.00,
      positions_available: 3,
      screening_questions: [
        { key: "food_safety", question: "Food safety certification?", expected: "yes" },
        { key: "availability", question: "Open availability?", expected: "yes" }
      ]
    },
    {
      title: "Dining Room Host",
      description: "Greet guests and manage the seating flow.",
      status: "draft",
      employment_type: "part_time",
      pay_rate_min: 16.00,
      pay_rate_max: 18.50,
      positions_available: 1
    }
  ],
  "Airport" => [
    {
      title: "Barista",
      description: "Prepare coffee drinks and handle mobile orders.",
      status: "published",
      employment_type: "seasonal",
      pay_rate_min: 18.00,
      pay_rate_max: 21.00,
      positions_available: 2,
      screening_questions: [
        { key: "coffee", question: "Coffee or espresso experience?", expected: "yes" },
        { key: "availability", question: "Open availability?", expected: "yes" }
      ]
    }
  ],
  "Mission" => [
    {
      title: "Produce Associate",
      description: "Maintain fresh produce displays and assist shoppers.",
      status: "published",
      employment_type: "full_time",
      pay_rate_min: 18.50,
      pay_rate_max: 21.50,
      positions_available: 2,
      screening_questions: [
        { key: "lifting", question: "Able to lift 25+ lbs?", expected: "yes" },
        { key: "availability", question: "Open availability?", expected: "yes" }
      ]
    },
    {
      title: "Stock Clerk",
      description: "Restock shelves and support inventory counts.",
      status: "published",
      employment_type: "part_time",
      pay_rate_min: 17.00,
      pay_rate_max: 19.00,
      positions_available: 3
    }
  ],
  "Marina" => [
    {
      title: "Assistant Store Manager",
      description: "Support daily operations and lead closing shifts.",
      status: "published",
      employment_type: "full_time",
      pay_rate_min: 24.00,
      pay_rate_max: 28.00,
      positions_available: 1
    }
  ],
  "North Beach" => [
    {
      title: "Cafe Lead",
      description: "Coach the team on drink quality and hospitality.",
      status: "published",
      employment_type: "full_time",
      pay_rate_min: 21.00,
      pay_rate_max: 25.00,
      positions_available: 1
    }
  ],
  "Sunset" => [
    {
      title: "Pastry Prep",
      description: "Bake and package pastries for morning service.",
      status: "closed",
      employment_type: "temporary",
      pay_rate_min: 19.50,
      pay_rate_max: 22.00,
      positions_available: 1
    }
  ]
}

job_seed_data.each do |location_name, jobs|
  location = Location.find_by(name: location_name)
  next unless location

  flow = HiringFlow.default_for(location.organization) || HiringFlow.create_default_for(location.organization)

  jobs.each do |attrs|
    job = location.jobs.find_or_create_by!(title: attrs[:title])
    job.update!(attrs.merge(organization_id: location.organization_id, hiring_flow_id: flow.id))
  end
end

puts "Seeded #{Job.count} jobs."

puts "Seeding candidates and applications..."

candidate_seed_data = [
  { first_name: "Sammy", last_name: "Robles", email: "sammy.robles@example.com", phone: "415-555-0101", source: "careers_page" },
  { first_name: "Nori", last_name: "Wilson", email: "nori.wilson@example.com", phone: "415-555-0102", source: "indeed" },
  { first_name: "Jae", last_name: "Park", email: "jae.park@example.com", phone: "415-555-0103", source: "referral" },
  { first_name: "Priya", last_name: "Patel", email: "priya.patel@example.com", phone: "415-555-0104", source: "text_to_apply" },
  { first_name: "Luis", last_name: "Martinez", email: "luis.martinez@example.com", phone: "415-555-0105", source: "careers_page" },
  { first_name: "Hana", last_name: "Kim", email: "hana.kim@example.com", phone: "415-555-0106", source: "indeed" },
  { first_name: "Marco", last_name: "Santos", email: "marco.santos@example.com", phone: "415-555-0107", source: "referral" },
  { first_name: "Taylor", last_name: "Ng", email: "taylor.ng@example.com", phone: "415-555-0108", source: "careers_page" },
  { first_name: "Ava", last_name: "Brown", email: "ava.brown@example.com", phone: "415-555-0109", source: "indeed" },
  { first_name: "Omar", last_name: "Khan", email: "omar.khan@example.com", phone: "415-555-0110", source: "text_to_apply" },
  { first_name: "Maya", last_name: "Singh", email: "maya.singh@example.com", phone: "415-555-0111", source: "referral" },
  { first_name: "Eli", last_name: "Chang", email: "eli.chang@example.com", phone: "415-555-0112", source: "careers_page" },
  { first_name: "Jordan", last_name: "Lee", email: "jordan.lee@example.com", phone: "415-555-0113", source: "indeed" },
  { first_name: "Sofia", last_name: "Garcia", email: "sofia.garcia@example.com", phone: "415-555-0114", source: "careers_page" },
  { first_name: "Ben", last_name: "Nguyen", email: "ben.nguyen@example.com", phone: "415-555-0115", source: "referral" },
  { first_name: "Ari", last_name: "Lopez", email: "ari.lopez@example.com", phone: "415-555-0116", source: "text_to_apply" },
  { first_name: "Claire", last_name: "Johnson", email: "claire.johnson@example.com", phone: "415-555-0117", source: "indeed" },
  { first_name: "Mateo", last_name: "Reyes", email: "mateo.reyes@example.com", phone: "415-555-0118", source: "careers_page" },
  { first_name: "Ivy", last_name: "Chen", email: "ivy.chen@example.com", phone: "415-555-0119", source: "referral" },
  { first_name: "Grace", last_name: "Kim", email: "grace.kim@example.com", phone: "415-555-0120", source: "careers_page" }
]

candidate_seed_data.each do |attrs|
  candidate = Candidate.find_or_initialize_by(email: attrs[:email])
  candidate.assign_attributes(attrs)
  candidate.save!
end

jobs = Job.includes(hiring_flow: :hiring_stages)
candidates = Candidate.all.to_a
stage_pool = [ "new" ] * 4 + [ "screening" ] * 3 + [ "review" ] * 2 + [ "interview" ] * 1 + [ "offer" ] * 1 + [ "hired" ] * 1 + [ "rejected" ] * 1

jobs.each do |job|
  stages_by_type = job.hiring_flow.hiring_stages.index_by(&:stage_type)
  next if stages_by_type.empty?

  candidates.sample(5).each do |candidate|
    next if JobApplication.exists?(candidate_id: candidate.id, job_id: job.id)

    initial_stage = stages_by_type["new"] || stages_by_type.values.first
    answers = {}
    if job.screening_questions.present?
      job.screening_questions.each do |question|
        key = question["key"] || question["id"] || question["question"]
        next if key.blank?

        expected = question["expected"].to_s
        answers[key.to_s] = rand < 0.75 ? expected : "no"
      end
    end

    application = JobApplication.create!(
      organization_id: job.organization_id,
      job: job,
      candidate: candidate,
      current_stage: initial_stage,
      screening_answers: answers,
      notes: "Applied via #{candidate.source.to_s.humanize}."
    )

    target_type = stage_pool.sample
    target_stage = stages_by_type[target_type] || initial_stage
    if target_stage != application.current_stage
      application.move_to_stage!(target_stage)
    end
  end
end

puts "Seeded #{Candidate.count} candidates and #{JobApplication.count} applications."
