import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../home/widgets/pet_illustration.dart';
import 'add_pet_screen.dart';
import 'models/pet.dart';

class PetProfileResult {
  final Pet? updatedPet;
  final bool deleted;

  const PetProfileResult({this.updatedPet, this.deleted = false});
}

class PetProfileScreen extends StatefulWidget {
  final Pet pet;
  final int completedTasks;
  final int pendingTasks;

  const PetProfileScreen({
    super.key,
    required this.pet,
    required this.completedTasks,
    required this.pendingTasks,
  });

  @override
  State<PetProfileScreen> createState() => _PetProfileScreenState();
}

class _PetProfileScreenState extends State<PetProfileScreen> {
  late Pet _pet;

  @override
  void initState() {
    super.initState();
    _pet = widget.pet;
  }

  Future<void> _editPet() async {
    final updated = await Navigator.of(context).push<Pet>(
      MaterialPageRoute(
        builder: (_) => AddPetScreen(existingPet: _pet),
      ),
    );
    if (updated != null && mounted) {
      setState(() {
        _pet = updated;
      });
    }
  }

  Future<void> _confirmDelete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Text('Delete ${_pet.name}?'),
        content: const Text(
          'This will remove this pet profile from your PawPlan dashboard.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: AppColors.white,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      Navigator.of(context).pop(const PetProfileResult(deleted: true));
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final totalTasks = widget.completedTasks + widget.pendingTasks;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          Navigator.of(context).pop(PetProfileResult(updatedPet: _pet));
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          title: const Text('Pet Profile'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () =>
                Navigator.of(context).pop(PetProfileResult(updatedPet: _pet)),
          ),
          actions: [
            IconButton(
              onPressed: _editPet,
              tooltip: 'Edit Pet',
              icon: const Icon(Icons.edit_outlined),
            ),
            IconButton(
              onPressed: _confirmDelete,
              tooltip: 'Delete Pet',
              icon: Icon(Icons.delete_outline_rounded,
                  color: Colors.red.shade400),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Header Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.pastelGreen.withValues(alpha: 0.42),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.pastelGreen, width: 1.2),
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.pastelGreen,
                          width: 2,
                        ),
                      ),
                      child: const PetIllustration(size: 100),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      _pet.name,
                      style: textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_pet.species} • ${_pet.breed}',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.deepSage.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Pet Details Card
              Text(
                'Pet Details',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Column(
                  children: [
                    _DetailRow(label: 'Age', value: _pet.age),
                    const Divider(height: 20),
                    _DetailRow(label: 'Life Stage', value: _pet.lifeStage),
                    const Divider(height: 20),
                    _DetailRow(label: 'Weight', value: _pet.weight),
                    const Divider(height: 20),
                    _DetailRow(label: 'Gender', value: _pet.gender),
                    const Divider(height: 20),
                    _DetailRow(label: 'Next Vet Visit', value: _pet.nextVet),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Care Summary Card
              Text(
                'Care Summary',
                style: textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.cardBorder),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _SummaryStat(
                        label: 'Total Tasks',
                        value: '$totalTasks',
                        color: AppColors.deepSage,
                      ),
                    ),
                    Expanded(
                      child: _SummaryStat(
                        label: 'Completed',
                        value: '${widget.completedTasks}',
                        color: AppColors.sageGreen,
                      ),
                    ),
                    Expanded(
                      child: _SummaryStat(
                        label: 'Pending',
                        value: '${widget.pendingTasks}',
                        color: AppColors.warmGrey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.warmGrey,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.deepSage,
              ),
        ),
      ],
    );
  }
}

class _SummaryStat extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const _SummaryStat({
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
                color: color,
              ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: AppColors.warmGrey,
              ),
        ),
      ],
    );
  }
}
