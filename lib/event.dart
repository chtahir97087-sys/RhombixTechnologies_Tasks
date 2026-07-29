class CollegeEvent {
  final String id;
  final String title;
  final String description;
  final DateTime date;
  final String location;
  final String category;
  bool isFavorite;

  CollegeEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    required this.category,
    this.isFavorite = false,
  });
}

final List<CollegeEvent> dummyEvents = [
  CollegeEvent(
    id: '1',
    title: 'Final Examination Schedule',
    description: 'The final examination schedule for the Fall semester has been released. Please check the notice board for details regarding seating plans.',
    date: DateTime.now().add(Duration(days: 5)),
    location: 'Main Exam Hall',
    category: 'Academic',
  ),
  CollegeEvent(
    id: '2',
    title: 'Tech Symposium 2024',
    description: 'Join us for a day of innovation and technology. Keynote speakers from top tech companies will share insights on AI.',
    date: DateTime.now().add(Duration(days: 10)),
    location: 'Auditorium',
    category: 'Seminar',
  ),
  CollegeEvent(
    id: '3',
    title: 'Annual Sports Meet',
    description: 'Register now for various track and field events. Events include 100m sprint, long jump, and relay races.',
    date: DateTime.now().add(Duration(days: 15)),
    location: 'College Ground',
    category: 'Sports',
  ),
  CollegeEvent(
    id: '4',
    title: 'Workshop: Flutter Development',
    description: 'A hands-on workshop on building cross-platform apps using Flutter. Bring your laptops.',
    date: DateTime.now().add(Duration(days: 2)),
    location: 'IT Lab 2',
    category: 'Workshop',
  ),
];
