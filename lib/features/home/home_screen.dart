import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../feeding/feeding_planner_screen.dart';
import '../pets/add_pet_screen.dart';
import '../pets/models/pet.dart';
import '../pets/pet_profile_screen.dart';
import 'widgets/pet_illustration.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  int _selectedPetIndex = 0;

  final List<Pet> _pets = [
    const Pet(
      id: '1',
      name: 'Milo',
      species: 'Dog',
      breed: 'Golden Retriever',
      age: '2 yrs',
      weight: '28 kg',
      gender: 'Male',
      nextVet: 'Jan 18',
    ),
  ];

  Future<void> _openPetProfile() async {
    final activePet = _pets[_selectedPetIndex];
    final completedCount = _tasks.where((t) => t.done).length;
    final pendingCount = _tasks.length - completedCount;

    final result = await Navigator.of(context).push<PetProfileResult>(
      MaterialPageRoute(
        builder: (_) => PetProfileScreen(
          pet: activePet,
          completedTasks: completedCount,
          pendingTasks: pendingCount,
        ),
      ),
    );

    if (result == null || !mounted) return;
    if (result.deleted) {
      setState(() {
        if (_pets.length > 1) {
          _pets.removeAt(_selectedPetIndex);
          if (_selectedPetIndex >= _pets.length) {
            _selectedPetIndex = _pets.length - 1;
          }
        }
      });
    } else if (result.updatedPet != null) {
      setState(() {
        _pets[_selectedPetIndex] = result.updatedPet!;
      });
    }
  }

  Future<void> _openAddPet() async {
    final newPet = await Navigator.of(context).push<Pet>(
      MaterialPageRoute(builder: (_) => const AddPetScreen()),
    );
    if (newPet != null && mounted) {
      setState(() {
        _pets.add(newPet);
        _selectedPetIndex = _pets.length - 1;
      });
    }
  }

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
    _CareTask(
      title: 'Brush Coat & Paws',
      subtitle: '8:00 PM • 10 mins grooming',
      icon: Icons.content_cut_rounded,
      done: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final activePet = _pets[_selectedPetIndex];
    final completedTasks = _tasks.where((t) => t.done).toList();
    final pendingTasks = _tasks.where((t) => !t.done).toList();
    final progress = _tasks.isEmpty ? 0.0 : completedTasks.length / _tasks.length;
    final progressPercent = (progress * 100).round();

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
                        'Every paw Deserves Care',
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
              const SizedBox(height: 16),

              // Multiple Pets Switcher + Add Pet Button
              SizedBox(
                height: 44,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    ...List.generate(_pets.length, (index) {
                      final pet = _pets[index];
                      final isSelected = index == _selectedPetIndex;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(pet.name),
                          selected: isSelected,
                          selectedColor: AppColors.pastelGreen,
                          backgroundColor: AppColors.white,
                          onSelected: (_) {
                            setState(() {
                              _selectedPetIndex = index;
                            });
                          },
                        ),
                      );
                    }),
                    ActionChip(
                      avatar: const Icon(
                        Icons.add_rounded,
                        size: 18,
                        color: AppColors.sageGreen,
                      ),
                      label: const Text('Add Pet'),
                      backgroundColor: AppColors.softMint,
                      onPressed: _openAddPet,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Pet Details Card
              GestureDetector(
                onTap: _openPetProfile,
                child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.pastelGreen.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: AppColors.pastelGreen,
                    width: 1.2,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const PetIllustration(size: 96),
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
                                activePet.name,
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${activePet.breed} • ${activePet.age} • ${activePet.gender}',
                                style: textTheme.bodyMedium?.copyWith(
                                  color:
                                      AppColors.deepSage.withValues(alpha: 0.8),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _PetStatPill(
                            icon: Icons.monitor_weight_outlined,
                            label: 'Weight',
                            value: activePet.weight,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _PetStatPill(
                            icon: Icons.vaccines_outlined,
                            label: 'Next Vet',
                            value: activePet.nextVet,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ),
              const SizedBox(height: 20),

              // Daily Progress Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Daily Progress',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          '$progressPercent%',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.sageGreen,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 10,
                        backgroundColor: AppColors.softMint,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          AppColors.sageGreen,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _ProgressCountBadge(
                            label: 'Pending',
                            count: pendingTasks.length,
                            backgroundColor: AppColors.cream,
                            textColor: AppColors.deepSage,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _ProgressCountBadge(
                            label: 'Completed',
                            count: completedTasks.length,
                            backgroundColor: AppColors.softMint,
                            textColor: AppColors.sageGreen,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Today's Tasks Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Today's Tasks",
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    '${completedTasks.length}/${_tasks.length} done',
                    style: textTheme.labelLarge?.copyWith(
                      color: AppColors.sageGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // Pending Tasks Section
              Text(
                'Pending Tasks (${pendingTasks.length})',
                style: textTheme.labelLarge?.copyWith(
                  color: AppColors.warmGrey,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              if (pendingTasks.isEmpty)
                const _EmptyTaskBanner(message: 'All tasks completed for today!')
              else
                ...pendingTasks.map(
                  (task) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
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

              const SizedBox(height: 14),

              // Completed Tasks Section
              Text(
                'Completed Tasks (${completedTasks.length})',
                style: textTheme.labelLarge?.copyWith(
                  color: AppColors.sageGreen,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              if (completedTasks.isEmpty)
                const _EmptyTaskBanner(message: 'No completed tasks yet.')
              else
                ...completedTasks.map(
                  (task) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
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
          if (index == 1) {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => const FeedingPlannerScreen(),
              ),
            );
            return;
          }
          if (index == 2) {
            _openPetProfile();
            return;
          }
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

class _PetStatPill extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _PetStatPill({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.white.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.sageGreen),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.warmGrey,
                    ),
              ),
              Text(
                value,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.deepSage,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProgressCountBadge extends StatelessWidget {
  final String label;
  final int count;
  final Color backgroundColor;
  final Color textColor;

  const _ProgressCountBadge({
    required this.label,
    required this.count,
    required this.backgroundColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(
            '$count',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ],
      ),
    );
  }
}

class _EmptyTaskBanner extends StatelessWidget {
  final String message;

  const _EmptyTaskBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: Text(
        message,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.warmGrey,
            ),
        textAlign: TextAlign.center,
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
