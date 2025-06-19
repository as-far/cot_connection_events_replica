# Clear previous data
EventSpeaker.delete_all
Speaker.delete_all
Event.delete_all

# Create speakers
speakers = [
  { name: "Ali Khan", designation: "CTO", company: "TechWave", image: "speakers/speaker1.jpg" },
  { name: "Sara Malik", designation: "Data Scientist", company: "InsightAI", image: "speakers/speaker2.jpg" },
  { name: "John Doe", designation: "Product Manager", company: "BuildCorp", image: "speakers/speaker3.jpg" }
].map { |attrs| Speaker.create!(attrs) }

# Create events
event1 = Event.create!(
  event_type: "in_person",
  name: "RailsConf Lahore",
  location: "Expo Center Lahore",
  start_time: DateTime.now + 5.days,
  end_time: DateTime.now + 6.days,
  description: "A conference focused on Ruby on Rails in the local ecosystem."
)

event2 = Event.create!(
  event_type: "online",
  name: "Web3 Tech Talk",
  location: "", # not needed for online
  start_time: DateTime.now + 10.days,
  end_time: DateTime.now + 10.days + 3.hours,
  description: "A deep dive into Web3 development and decentralization trends."
)

event3 = Event.create!(
  event_type: "online",
  name: "Web3 Tech Talk 3",
  location: "", # not needed for online
  start_time: DateTime.now + 10.days,
  end_time: DateTime.now + 10.days + 3.hours,
  description: "A deep dive into Web3 development and decentralization trends."
)
event4 = Event.create!(
  event_type: "online",
  name: "Web3 Tech Talk 2",
  location: "", # not needed for online
  start_time: DateTime.now + 10.days,
  end_time: DateTime.now + 10.days + 3.hours,
  description: "A deep dive into Web3 development and decentralization trends."
)

event5 = Event.create!(
  event_type: "in_person",
  name: "RailsConf Lahore 2",
  location: "Expo Center Lahore",
  start_time: DateTime.now + 5.days,
  end_time: DateTime.now + 6.days,
  description: "A conference focused on Ruby on Rails in the local ecosystem."
)
event6 = Event.create!(
  event_type: "in_person",
  name: "RailsConf Lahore 3",
  location: "Expo Center Lahore",
  start_time: DateTime.now + 5.days,
  end_time: DateTime.now + 6.days,
  description: "A conference focused on Ruby on Rails in the local ecosystem."
)



# Associate speakers to events
event1.speakers << speakers[0] << speakers[1]
event2.speakers << speakers[1] << speakers[2]
event4.speakers << speakers[2]
event5.speakers << speakers[1] << speakers[2] << speakers[0]
event6.speakers << speakers[0] << speakers[2]



puts "✅ Seeded #{Speaker.count} speakers and #{Event.count} events."
