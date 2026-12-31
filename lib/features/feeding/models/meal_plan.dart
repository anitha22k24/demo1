class MealPlan {
  final String id;
  final String name;
  final String time;
  final String schedule;
  final String portion;
  bool completed;

  MealPlan({
    required this.id,
    required this.name,
    required this.time,
    required this.schedule,
    required this.portion,
    this.completed = false,
  });
}
