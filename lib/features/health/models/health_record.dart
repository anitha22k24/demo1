class HealthRecord {
  final String id;
  final String type; // Vaccination, Deworming, Vet Appointment
  final String title;
  final String date;
  final String notes;
  bool reminderEnabled;
  bool completed;

  HealthRecord({
    required this.id,
    required this.type,
    required this.title,
    required this.date,
    this.notes = '',
    this.reminderEnabled = true,
    this.completed = false,
  });
}
