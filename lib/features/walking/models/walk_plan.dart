class WalkPlan {
  final String id;
  final String title;
  final String time;
  final String duration;
  final String notes;
  final String dateLabel;
  bool completed;

  WalkPlan({
    required this.id,
    required this.title,
    required this.time,
    required this.duration,
    required this.notes,
    this.dateLabel = 'Today',
    this.completed = false,
  });
}
