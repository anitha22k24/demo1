import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'models/grooming_task.dart';

class GroomingPlannerScreen extends StatefulWidget {
  const GroomingPlannerScreen({super.key});

  @override
  State<GroomingPlannerScreen> createState() => _GroomingPlannerScreenState();
}

class _GroomingPlannerScreenState extends State<GroomingPlannerScreen> {
  final List<GroomingTask> _tasks = [
    GroomingTask(
      id: '1',
      category: 'Bathing',
      frequency: 'Every 2 weeks',
      nextDue: 'Due in 3 days',
      icon: Icons.bathtub_outlined,
      completed: false,
    ),
    GroomingTask(
      id: '2',
      category: 'Brushing',
      frequency: 'Every 2 days',
      nextDue: 'Today',
      icon: Icons.brush_outlined,
      completed: true,
    ),
    GroomingTask(
      id: '3',
      category: 'Nail Care',
      frequency: 'Every 3 weeks',
      nextDue: 'Due next week',
      icon: Icons.content_cut_rounded,
      completed: false,
    ),
    GroomingTask(
      id: '4',
      category: 'Ear Cleaning',
      frequency: 'Weekly',
      nextDue: 'Due tomorrow',
      icon: Icons.hearing_outlined,
      completed: false,
    ),
    GroomingTask(
      id: '5',
      category: 'Dental Care',
      frequency: 'Daily',
      nextDue: 'Today',
      icon: Icons.clean_hands_outlined,
      completed: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final completedCount = _tasks.where((t) => t.completed).length;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Grooming Planner'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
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
                      'Grooming Routine',
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$completedCount of ${_tasks.length} routines up to date',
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
                    Icons.content_cut_rounded,
                    color: AppColors.sageGreen,
                    size: 26,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Grooming Cards
          ..._tasks.map(
            (task) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () {
                  setState(() {
                    task.completed = !task.completed;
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
                          color: task.completed
                              ? AppColors.softMint
                              : AppColors.cream,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          task.icon,
                          color: task.completed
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
                              task.category,
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                decoration: task.completed
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${task.frequency} • ${task.nextDue}',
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
                          color: task.completed
                              ? AppColors.sageGreen
                              : AppColors.cream,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: task.completed
                                ? AppColors.sageGreen
                                : AppColors.cardBorder,
                          ),
                        ),
                        child: task.completed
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
