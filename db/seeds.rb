Attendance.destroy_all
Event.destroy_all
Category.destroy_all
User.destroy_all

strength = Category.create(name: "Siła")
cardio = Category.create(name: "Cardio")
zen = Category.create(name: "Cross")
zen1 = Category.create(name: "Bodybuilding")
zen2 = Category.create(name: "Joga")

u1 = User.create(name: "Dominik Popek")
u2 = User.create(name: "Michał Pieczonka")

e1 = Event.create(title: "CrossFit Blast", description: "Wysoka intensywność dla każdego.")
e1.categories << [strength, cardio]
e1.users << u1

e2 = Event.create(title: "Wieczorna Joga", description: "Wyciszenie i rozciąganie po ciężkim dniu.")
e2.categories << zen
e2.users << u2