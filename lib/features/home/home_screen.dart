import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'widgets/pet_illustration.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<_CareTask> _tasks = [
    _CareTask(
      title: 'Morning Walk',
      subtitle: '7:30 AM • 30 mins',
      icon: Icons.directions_walk_rounded,
      done: true,
    ),
    _CareTask(
      title: 'Breakfast & Vitamins',
      subtitle: '8:15 AM • 1.5 cups kibble',
      icon: Icons.restaurant_rounded,
      done: true,
    ),
    _CareTask(
      title: 'Evening Park Play',
      subtitle: '5:30 PM • Fetch & socialization',
      icon: Icons.sports_baseball_rounded,
      done: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PawPlan',
                        style: textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Daily care for your best friend',
                        style: textTheme.bodyMedium?.copyWith(
                          color: AppColors.warmGrey,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_none_rounded),
                      color: AppColors.deepSage,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Hero Pet Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.pastelGreen.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: AppColors.pastelGreen,
                    width: 1.2,
                  ),
                ),
                child: Row(
                  children: [
                    const PetIllustration(size: 104),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              'Happy & Healthy',
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.sageGreen,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Milo',
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Golden Retriever • 2 yrs',
                            style: textTheme.bodyMedium?.copyWith(
                              color: AppColors.deepSage.withValues(alpha: 0.8),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Quick Actions
              Text(
                'Quick Actions',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.medical_services_outlined,
                      label: 'Vet Visit',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.restaurant_menu_rounded,
                      label: 'Meals',
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.content_cut_rounded,
                      label: 'Grooming',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Today's Care
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Care",
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${_tasks.where((t) => t.done).length}/${_tasks.length} done',
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.sageGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ..._tasks.map(
                (task) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _CareTaskCard(
                    task: task,
                    onToggle: () {
                      setState(() {
                        task.done = !task.done;
                      });
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: AppColors.white,
        indicatorColor: AppColors.softMint,
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded, color: AppColors.sageGreen),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon:
                Icon(Icons.calendar_today_rounded, color: AppColors.sageGreen),
            label: 'Schedule',
          ),
          NavigationDestination(
            icon: Icon(Icons.pets_outlined),
            selectedIcon: Icon(Icons.pets_rounded, color: AppColors.sageGreen),
            label: 'Pets',
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;

  const _QuickActionCard({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.softMint,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.sageGreen, size: 22),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _CareTask {
  final String title;
  final String subtitle;
  final IconData icon;
  bool done;

  _CareTask({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.done,
  });
}

class _CareTaskCard extends StatelessWidget {
  final _CareTask task;
  final VoidCallback onToggle;

  const _CareTaskCard({
    required this.task,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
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
                color: task.done ? AppColors.softMint : AppColors.cream,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                task.icon,
                color: task.done ? AppColors.sageGreen : AppColors.warmGrey,
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          decoration:
                              task.done ? TextDecoration.lineThrough : null,
                        ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    task.subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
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
                color: task.done ? AppColors.sageGreen : AppColors.cream,
                shape: BoxShape.circle,
                border: Border.all(
                  color: task.done ? AppColors.sageGreen : AppColors.cardBorder,
                ),
              ),
              child: task.done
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
