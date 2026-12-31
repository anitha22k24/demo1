import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'models/walk_plan.dart';

class WalkingPlannerScreen extends StatefulWidget {
  const WalkingPlannerScreen({super.key});

  @override
  State<WalkingPlannerScreen> createState() => _WalkingPlannerScreenState();
}

class _WalkingPlannerScreenState extends State<WalkingPlannerScreen> {
  final List<WalkPlan> _walks = [
    WalkPlan(
      id: '1',
      title: 'Morning Neighborhood Walk',
      time: '7:30 AM',
      duration: '30 mins',
      notes: 'Sunny weather, great energy',
      dateLabel: 'Today',
      completed: true,
    ),
    WalkPlan(
      id: '2',
      title: 'Evening Park Walk',
      time: '5:45 PM',
      duration: '40 mins',
      notes: 'Bring water bottle & ball',
      dateLabel: 'Today',
      completed: false,
    ),
    WalkPlan(
      id: '3',
      title: 'Trail Walk',
      time: '6:00 PM',
      duration: '45 mins',
      notes: 'Met friendly golden retriever',
      dateLabel: 'Yesterday',
      completed: true,
    ),
  ];

  Future<void> _openAddWalkSheet() async {
    final newWalk = await showModalBottomSheet<WalkPlan>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => const _AddWalkSheet(),
    );

    if (newWalk != null && mounted) {
      setState(() {
        _walks.insert(0, newWalk);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final todayWalks = _walks.where((w) => w.dateLabel == 'Today').toList();
    final historyWalks = _walks.where((w) => w.dateLabel != 'Today').toList();

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Walking Planner'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddWalkSheet,
        backgroundColor: AppColors.sageGreen,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Walk'),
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
                      "Today's Walks",
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${todayWalks.where((w) => w.completed).length} of ${todayWalks.length} completed',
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
                    Icons.directions_walk_rounded,
                    color: AppColors.sageGreen,
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          Text(
            'Planned Walks',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...todayWalks.map(
            (walk) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _WalkCard(
                walk: walk,
                onToggle: () {
                  setState(() {
                    walk.completed = !walk.completed;
                  });
                },
              ),
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'Walking History',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          ...historyWalks.map(
            (walk) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _WalkCard(walk: walk),
            ),
          ),
        ],
      ),
    );
  }
}

class _WalkCard extends StatelessWidget {
  final WalkPlan walk;
  final VoidCallback? onToggle;

  const _WalkCard({required this.walk, this.onToggle});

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
                color: walk.completed ? AppColors.softMint : AppColors.cream,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                Icons.directions_walk_rounded,
                color: walk.completed ? AppColors.sageGreen : AppColors.warmGrey,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    walk.title,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${walk.dateLabel} • ${walk.time} • ${walk.duration}',
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.sageGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (walk.notes.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      walk.notes,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.warmGrey,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (onToggle != null)
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: walk.completed ? AppColors.sageGreen : AppColors.cream,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: walk.completed
                        ? AppColors.sageGreen
                        : AppColors.cardBorder,
                  ),
                ),
                child: walk.completed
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

class _AddWalkSheet extends StatefulWidget {
  const _AddWalkSheet();

  @override
  State<_AddWalkSheet> createState() => _AddWalkSheetState();
}

class _AddWalkSheetState extends State<_AddWalkSheet> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _durationController = TextEditingController(text: '30 mins');
  final _notesController = TextEditingController();
  TimeOfDay _selectedTime = const TimeOfDay(hour: 17, minute: 30);

  @override
  void dispose() {
    _titleController.dispose();
    _durationController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && mounted) {
      setState(() => _selectedTime = picked);
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final walk = WalkPlan(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim().isEmpty
          ? 'Walk'
          : _titleController.text.trim(),
      time: _selectedTime.format(context),
      duration: _durationController.text.trim(),
      notes: _notesController.text.trim(),
      dateLabel: 'Today',
    );
    Navigator.of(context).pop(walk);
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
              'Add Walk',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _titleController,
              decoration: InputDecoration(
                hintText: 'Walk title (e.g. Evening Park Walk)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _pickTime,
                    borderRadius: BorderRadius.circular(18),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: AppColors.cardBorder),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Time', style: textTheme.bodyMedium),
                          Text(
                            _selectedTime.format(context),
                            style: textTheme.titleSmall?.copyWith(
                              color: AppColors.sageGreen,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _durationController,
                    decoration: InputDecoration(
                      hintText: 'Duration',
                      filled: true,
                      fillColor: AppColors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                        borderSide:
                            const BorderSide(color: AppColors.cardBorder),
                      ),
                    ),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _notesController,
              maxLines: 2,
              decoration: InputDecoration(
                hintText: 'Notes (e.g. bring treats or water)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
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
                child: const Text('Save Walk'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
