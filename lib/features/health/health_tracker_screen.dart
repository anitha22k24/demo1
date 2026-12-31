import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import 'models/health_record.dart';

class HealthTrackerScreen extends StatefulWidget {
  const HealthTrackerScreen({super.key});

  @override
  State<HealthTrackerScreen> createState() => _HealthTrackerScreenState();
}

class _HealthTrackerScreenState extends State<HealthTrackerScreen> {
  String _selectedFilter = 'All';

  static const List<String> _filters = [
    'All',
    'Vaccination',
    'Deworming',
    'Vet Appointment',
  ];

  final List<HealthRecord> _records = [
    HealthRecord(
      id: '1',
      type: 'Vaccination',
      title: 'Rabies Booster',
      date: 'Jan 18, 2027',
      notes: 'Green Paws Clinic',
      reminderEnabled: true,
      completed: false,
    ),
    HealthRecord(
      id: '2',
      type: 'Deworming',
      title: 'Quarterly Deworming',
      date: 'Feb 02, 2027',
      notes: 'Scheduled check',
      reminderEnabled: true,
      completed: false,
    ),
    HealthRecord(
      id: '3',
      type: 'Vet Appointment',
      title: 'Annual Wellness Checkup',
      date: 'Jan 18, 2027',
      notes: 'Dr. Rivera • 10:30 AM',
      reminderEnabled: true,
      completed: false,
    ),
    HealthRecord(
      id: '4',
      type: 'Vaccination',
      title: 'DHPP Core Vaccine',
      date: 'Oct 12, 2026',
      notes: 'Completed at Green Paws Clinic',
      reminderEnabled: false,
      completed: true,
    ),
    HealthRecord(
      id: '5',
      type: 'Deworming',
      title: 'Routine Deworming',
      date: 'Nov 01, 2026',
      notes: 'Completed on schedule',
      reminderEnabled: false,
      completed: true,
    ),
  ];

  Future<void> _openAddRecordSheet() async {
    final newRecord = await showModalBottomSheet<HealthRecord>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => const _AddHealthRecordSheet(),
    );

    if (newRecord != null && mounted) {
      setState(() {
        _records.insert(0, newRecord);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final filtered = _selectedFilter == 'All'
        ? _records
        : _records.where((r) => r.type == _selectedFilter).toList();

    final upcoming = filtered.where((r) => !r.completed).toList();
    final history = filtered.where((r) => r.completed).toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Health & Vet Tracker'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddRecordSheet,
        backgroundColor: AppColors.sageGreen,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Record'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 96),
        children: [
          // Filter Chips
          SizedBox(
            height: 44,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: _filters.map((filter) {
                final selected = filter == _selectedFilter;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(filter),
                    selected: selected,
                    selectedColor: AppColors.pastelGreen,
                    backgroundColor: AppColors.white,
                    onSelected: (_) => setState(() => _selectedFilter = filter),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 18),

          Text(
            'Upcoming (${upcoming.length})',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...upcoming.map(
            (record) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _HealthRecordCard(
                record: record,
                onToggleComplete: () {
                  setState(() {
                    record.completed = !record.completed;
                  });
                },
                onToggleReminder: () {
                  setState(() {
                    record.reminderEnabled = !record.reminderEnabled;
                  });
                },
              ),
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'History (${history.length})',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...history.map(
            (record) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _HealthRecordCard(
                record: record,
                onToggleComplete: () {
                  setState(() {
                    record.completed = !record.completed;
                  });
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HealthRecordCard extends StatelessWidget {
  final HealthRecord record;
  final VoidCallback onToggleComplete;
  final VoidCallback? onToggleReminder;

  const _HealthRecordCard({
    required this.record,
    required this.onToggleComplete,
    this.onToggleReminder,
  });

  IconData _iconForType(String type) {
    switch (type) {
      case 'Vaccination':
        return Icons.vaccines_outlined;
      case 'Deworming':
        return Icons.shield_outlined;
      default:
        return Icons.local_hospital_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: record.completed ? AppColors.softMint : AppColors.cream,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              _iconForType(record.type),
              color: record.completed ? AppColors.sageGreen : AppColors.deepSage,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.title,
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${record.type} • ${record.date}',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.sageGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (record.notes.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    record.notes,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.warmGrey,
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (onToggleReminder != null && !record.completed)
            IconButton(
              onPressed: onToggleReminder,
              tooltip: 'Toggle Reminder',
              icon: Icon(
                record.reminderEnabled
                    ? Icons.notifications_active_rounded
                    : Icons.notifications_off_outlined,
                color: record.reminderEnabled
                    ? AppColors.sageGreen
                    : AppColors.warmGrey,
                size: 20,
              ),
            ),
          InkWell(
            onTap: onToggleComplete,
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: record.completed ? AppColors.sageGreen : AppColors.cream,
                shape: BoxShape.circle,
                border: Border.all(
                  color: record.completed
                      ? AppColors.sageGreen
                      : AppColors.cardBorder,
                ),
              ),
              child: record.completed
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: AppColors.white,
                    )
                  : null,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddHealthRecordSheet extends StatefulWidget {
  const _AddHealthRecordSheet();

  @override
  State<_AddHealthRecordSheet> createState() => _AddHealthRecordSheetState();
}

class _AddHealthRecordSheetState extends State<_AddHealthRecordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _notesController = TextEditingController();

  String _selectedType = 'Vaccination';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 7));
  bool _reminderEnabled = true;

  static const List<String> _types = [
    'Vaccination',
    'Deworming',
    'Vet Appointment',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null && mounted) {
      setState(() => _selectedDate = picked);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final record = HealthRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: _selectedType,
      title: _titleController.text.trim(),
      date: DateFormat('MMM d, yyyy').format(_selectedDate),
      notes: _notesController.text.trim(),
      reminderEnabled: _reminderEnabled,
    );
    Navigator.of(context).pop(record);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.cardBorder,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Add Health Record',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: _types.map((t) {
                return ChoiceChip(
                  label: Text(t),
                  selected: t == _selectedType,
                  selectedColor: AppColors.pastelGreen,
                  backgroundColor: AppColors.white,
                  onSelected: (_) => setState(() => _selectedType = t),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Title (e.g. Rabies Booster)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Date', style: textTheme.bodyMedium),
                    Text(
                      DateFormat('MMM d, yyyy').format(_selectedDate),
                      style: textTheme.titleSmall?.copyWith(
                        color: AppColors.sageGreen,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              decoration: InputDecoration(
                hintText: 'Clinic or notes (optional)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Enable Reminder'),
              activeThumbColor: AppColors.sageGreen,
              value: _reminderEnabled,
              onChanged: (v) => setState(() => _reminderEnabled = v),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: _save,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.sageGreen,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                child: const Text('Save Record'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
