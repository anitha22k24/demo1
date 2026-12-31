import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'models/playtime_activity.dart';

class PlaytimePlannerScreen extends StatefulWidget {
  const PlaytimePlannerScreen({super.key});

  @override
  State<PlaytimePlannerScreen> createState() => _PlaytimePlannerScreenState();
}

class _PlaytimePlannerScreenState extends State<PlaytimePlannerScreen> {
  final List<PlaytimeActivity> _activities = [
    PlaytimeActivity(
      id: '1',
      name: 'Fetch in the Park',
      schedule: 'Daily • 5:30 PM',
      duration: '25 mins',
      dateLabel: 'Today',
      completed: false,
    ),
    PlaytimeActivity(
      id: '2',
      name: 'Puzzle Toy Enrichment',
      schedule: 'Daily • 2:00 PM',
      duration: '15 mins',
      dateLabel: 'Today',
      completed: true,
    ),
    PlaytimeActivity(
      id: '3',
      name: 'Tug-of-War Session',
      schedule: 'Daily • 6:30 PM',
      duration: '15 mins',
      dateLabel: 'Yesterday',
      completed: true,
    ),
  ];

  Future<void> _openAddActivitySheet() async {
    final newActivity = await showModalBottomSheet<PlaytimeActivity>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => const _AddPlaytimeSheet(),
    );

    if (newActivity != null && mounted) {
      setState(() {
        _activities.insert(0, newActivity);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final planned = _activities.where((a) => !a.completed).toList();
    final history = _activities.where((a) => a.completed).toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Playtime Planner'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddActivitySheet,
        backgroundColor: AppColors.sageGreen,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Activity'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 96),
        children: [
          // Summary Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.pastelGreen.withValues(alpha: 0.42),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.pastelGreen, width: 1.2),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Active Playtime',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${history.length} completed • ${planned.length} planned',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.deepSage.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.sports_baseball_rounded,
                    color: AppColors.sageGreen,
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'Planned Activities (${planned.length})',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...planned.map(
            (activity) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _PlaytimeCard(
                activity: activity,
                onToggle: () {
                  setState(() {
                    activity.completed = !activity.completed;
                  });
                },
              ),
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'Completed Activity History (${history.length})',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...history.map(
            (activity) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _PlaytimeCard(
                activity: activity,
                onToggle: () {
                  setState(() {
                    activity.completed = !activity.completed;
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

class _PlaytimeCard extends StatelessWidget {
  final PlaytimeActivity activity;
  final VoidCallback onToggle;

  const _PlaytimeCard({
    required this.activity,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onToggle,
      borderRadius: BorderRadius.circular(22),
      child: Container(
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
                color: activity.completed ? AppColors.softMint : AppColors.cream,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.sports_baseball_rounded,
                color: activity.completed
                    ? AppColors.sageGreen
                    : AppColors.warmGrey,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.name,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${activity.dateLabel} • ${activity.schedule} • ${activity.duration}',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.warmGrey,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color:
                    activity.completed ? AppColors.sageGreen : AppColors.cream,
                shape: BoxShape.circle,
                border: Border.all(
                  color: activity.completed
                      ? AppColors.sageGreen
                      : AppColors.cardBorder,
                ),
              ),
              child: activity.completed
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: AppColors.white,
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class _AddPlaytimeSheet extends StatefulWidget {
  const _AddPlaytimeSheet();

  @override
  State<_AddPlaytimeSheet> createState() => _AddPlaytimeSheetState();
}

class _AddPlaytimeSheetState extends State<_AddPlaytimeSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _scheduleController = TextEditingController(text: 'Daily • 5:00 PM');
  final _durationController = TextEditingController(text: '20 mins');

  @override
  void dispose() {
    _nameController.dispose();
    _scheduleController.dispose();
    _durationController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final activity = PlaytimeActivity(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      schedule: _scheduleController.text.trim(),
      duration: _durationController.text.trim(),
    );
    Navigator.of(context).pop(activity);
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
              'Add Playtime Activity',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Activity name (e.g. Fetch in the Park)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter activity name' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _scheduleController,
              decoration: InputDecoration(
                hintText: 'Schedule (e.g. Daily • 5:00 PM)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter schedule' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _durationController,
              decoration: InputDecoration(
                hintText: 'Duration (e.g. 20 mins)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter duration' : null,
            ),
            const SizedBox(height: 20),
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
                child: const Text('Save Activity'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
