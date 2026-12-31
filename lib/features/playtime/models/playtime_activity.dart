class PlaytimeActivity {
  final String id;
  final String name;
  final String schedule;
  final String duration;
  final String dateLabel;
  bool completed;

  PlaytimeActivity({
    required this.id,
    required this.name,
    required this.schedule,
    required this.duration,
    this.dateLabel = 'Today',
    this.completed = false,
  });
}
