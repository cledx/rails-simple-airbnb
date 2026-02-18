
puts "Cleaning database..."
Flat.destroy_all

puts "Creating flats..."

NAMES = [
  "Pineapple Paradise Pad",
  "Conch Street Coral Cottage",
  "Jellyfish Fields Retreat",
  "Rock Bottom Reef Residence",
  "Squidward’s Seaside Suite",
  "Krusty Krab Crew Quarters",
  "Bubble Bass Bungalow",
  "Pearl’s Luxury Lagoon Loft",
  "Mermaid Man Manor",
  "Barnacle Bay Beach House",
  "Seahorse Shores Shack",
  "Anchor Arms Apartment",
  "Salty Spitoon Surf Flat",
  "Goo Lagoon Getaway",
  "Neptune’s Palace Penthouse",
  "Floating Kelp Forest Flat",
  "Sunken Ship Studio",
  "Treasure Trench Townhouse",
  "Deep Sea Diner Duplex",
  "Coral Cove Cabin",
  "Poseidon Place Pad",
  "Clam Shell Cottage"
]

ADDRESSES = [
  "124 Conch Street, Bikini Bottom",
  "7 Jellyfish Lane, Jellyfish Fields",
  "88 Coral Way, Reef District",
  "3 Pineapple Plaza, Downtown Bottom",
  "45 Anchor Drive, Harbor Heights",
  "16 Goo Lagoon Road, Beachfront",
  "9 Kelp Forest Trail, Seaside Woods",
  "201 Barnacle Boulevard, Old Town",
  "33 Treasure Trench, Lower Reef",
  "77 Rock Bottom Rise, Depth Zone",
  "5 Seashell Street, Coral Cove",
  "19 Ocean Breeze Ave, Lagoon Side",
  "42 Pearl Place, Uptown Reef",
  "101 Neptune Way, Royal District",
  "12 Shipwreck Shore, Sunken Bay",
  "29 Salty Spray Street, Marina Point",
  "66 Clam Court, Shell District",
  "8 Bubble Boulevard, Floating Flats",
  "150 Tidepool Terrace, Waterfront",
  "90 Deep Sea Drive, Trench View",
  "24 Starfish Street, Sandy Shores"
]

DESCRIPTIONS = [
  "A cheerful underwater flat filled with sea light, coral décor, and a relaxing ocean breeze drifting through every room.",
  "Cozy and colourful with jellyfish views right outside the window — perfect for peaceful evenings and bubble baths.",
  "A modern reef-style home with soft glowing coral walls and plenty of space for friends and fun.",
  "Deep-sea themed living with panoramic ocean views and a calming aquatic atmosphere.",
  "Stylish yet quirky, ideal for artists, musicians, and anyone who enjoys seaside serenity.",
  "Bright open-plan flat just steps away from the liveliest spots in Bikini Bottom.",
  "A comfortable hideaway featuring coral furniture and gentle wave sounds all night long.",
  "Luxury underwater living with shimmering pearl accents and spacious rooms.",
  "Classic ocean manor with vintage nautical décor and plenty of charm.",
  "Beachfront flat where you can watch sea creatures drift by all day long.",
  "Rustic yet warm with kelp-wood finishes and natural light filtering through.",
  "Perfect starter flat with cozy rooms and easy access to town attractions.",
  "Fun and lively surf-style flat great for social gatherings and relaxation.",
  "Peaceful lagoon-side retreat ideal for swimming and sun-soaked naps.",
  "Royal-style residence with elegant coral arches and glowing ocean views.",
  "Nature-immersed flat surrounded by lush kelp forests and marine life.",
  "Unique studio built into a sunken ship — adventurous and atmospheric.",
  "Spacious trench-side townhouse with beautiful deep-sea scenery.",
  "Charming duplex close to dining spots and entertainment hubs.",
  "Quiet coastal cabin for relaxing underwater weekends.",
  "Spacious modern pad with stunning reef sunsets every evening."
]

10.times do
  Flat.create!(
    name: NAMES.sample,
    address: ADDRESSES.sample,
    description: DESCRIPTIONS.sample,
    price_per_night: [60, 80, 100, 120, 150, 200].sample,
    number_of_guests: rand(1..6),
    img: "house_1.png"
  )
end

puts "Done! Created #{Flat.count} flats."