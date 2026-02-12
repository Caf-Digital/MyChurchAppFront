class AgendaEvent {
  final String title;
  final String description;
  final String location;
  final DateTime date;
  final String? time;
  final String action;

  AgendaEvent({
    required this.title,
    required this.description,
    required this.location,
    required this.date,
    this.time,
    required this.action,
  });
}