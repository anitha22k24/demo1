import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'models/meal_plan.dart';

class FeedingPlannerScreen extends StatefulWidget {
  const FeedingPlannerScreen({super.key});

  @override
  State<FeedingPlannerScreen> createState() => _FeedingPlannerScreenState();
}

class _FeedingPlannerScreenState extends State<FeedingPlannerScreen> {
  final List<MealPlan> _meals = [
    MealPlan(
      id: '1',
      name: 'Morning Kibble',
      time: '8:00 AM',
      schedule: 'Daily',
      portion: '1.5 cups',
      completed: true,
    ),
    MealPlan(
      id: '2',
      name: 'Afternoon Snack',
      time: '1:30 PM',
      schedule: 'Daily',
      portion: '2 dental treats',
      completed: false,
    ),
    MealPlan(
      id: '3',
      name: 'Evening Dinner',
      time: '6:30 PM',
      schedule: 'Daily',
      portion: '1.5 cups + omega oil',
      completed: false,
    ),
  ];

  Future<void> _openAddMealSheet() async {
    final newMeal = await showModalBottomSheet<MealPlan>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => const _AddMealSheet(),
    );

    if (newMeal != null && mounted) {
      setState(() {
        _meals.add(newMeal);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final completedCount = _meals.where((m) => m.completed).length;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Feeding Planner'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddMealSheet,
        backgroundColor: AppColors.sageGreen,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add Meal'),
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
                      "Today's Meals",
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$completedCount of ${_meals.length} completed',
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
                    Icons.restaurant_menu_rounded,
                    color: AppColors.sageGreen,
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Meal Cards
          ..._meals.map(
            (meal) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () {
                  setState(() {
                    meal.completed = !meal.completed;
                  });
                },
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
                          color: meal.completed
                              ? AppColors.softMint
                              : AppColors.cream,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.restaurant_rounded,
                          color: meal.completed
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
                              meal.name,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                decoration: meal.completed
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Wrap(
                              spacing: 8,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                Text(
                                  '${meal.time} • ${meal.portion}',
                                  style: textTheme.bodySmall?.copyWith(
                                    color: AppColors.warmGrey,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.softMint,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    meal.schedule,
                                    style: textTheme.labelSmall?.copyWith(
                                      color: AppColors.sageGreen,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: meal.completed
                              ? AppColors.sageGreen
                              : AppColors.cream,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: meal.completed
                                ? AppColors.sageGreen
                                : AppColors.cardBorder,
                          ),
                        ),
                        child: meal.completed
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
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AddMealSheet extends StatefulWidget {
  const _AddMealSheet();

  @override
  State<_AddMealSheet> createState() => _AddMealSheetState();
}

class _AddMealSheetState extends State<_AddMealSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _portionController = TextEditingController();

  TimeOfDay _selectedTime = const TimeOfDay(hour: 8, minute: 0);
  String _selectedSchedule = 'Daily';

  static const List<String> _schedules = ['Daily', 'Weekdays', 'Weekends'];

  @override
  void dispose() {
    _nameController.dispose();
    _portionController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && mounted) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final meal = MealPlan(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      time: _selectedTime.format(context),
      schedule: _selectedSchedule,
      portion: _portionController.text.trim().isEmpty
          ? '1 serving'
          : _portionController.text.trim(),
    );
    Navigator.of(context).pop(meal);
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
              'Add Meal',
              style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Meal name (e.g. Lunch)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Enter meal name' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _portionController,
              decoration: InputDecoration(
                hintText: 'Portion (e.g. 1 cup kibble)',
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: const BorderSide(color: AppColors.cardBorder),
                ),
              ),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: _pickTime,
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
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              children: _schedules.map((s) {
                return ChoiceChip(
                  label: Text(s),
                  selected: s == _selectedSchedule,
                  selectedColor: AppColors.pastelGreen,
                  backgroundColor: AppColors.white,
                  onSelected: (_) => setState(() => _selectedSchedule = s),
                );
              }).toList(),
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
                child: const Text('Save Meal'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
