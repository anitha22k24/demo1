import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_theme.dart';
import '../home/widgets/pet_illustration.dart';
import 'data/breed_catalog.dart';
import 'models/pet.dart';
import 'utils/pet_age_helper.dart';

class AddPetScreen extends StatefulWidget {
  final Pet? existingPet;

  const AddPetScreen({super.key, this.existingPet});

  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();

  DateTime _birthDate = DateTime.now().subtract(const Duration(days: 365 * 2));
  String _selectedSpecies = 'Dog';
  String _selectedGender = 'Male';
  String _selectedPhoto = 'Default';

  static const List<String> _speciesOptions = [
    'Dog',
    'Cat',
    'Bird',
    'Rabbit',
    'Other',
  ];

  static const List<String> _genderOptions = ['Male', 'Female'];

  static const List<String> _photoOptions = [
    'Default',
    'Sunny',
    'Mint',
    'Cream',
  ];

  @override
  void initState() {
    super.initState();
    final pet = widget.existingPet;
    if (pet != null) {
      _nameController.text = pet.name;
      _breedController.text = pet.breed;
      _weightController.text = pet.weight;
      _selectedSpecies = pet.species;
      _selectedGender = pet.gender;
      _selectedPhoto = pet.photoLabel ?? 'Default';
      if (pet.birthDate != null) {
        _birthDate = pet.birthDate!;
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate,
      firstDate: DateTime(now.year - 30),
      lastDate: now,
    );
    if (picked != null && mounted) {
      setState(() {
        _birthDate = picked;
      });
    }
  }

  Future<void> _openBreedSearch() async {
    final breeds = BreedCatalog.forSpecies(_selectedSpecies);
    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => _BreedSearchSheet(
        species: _selectedSpecies,
        breeds: breeds,
      ),
    );
    if (selected != null && mounted) {
      setState(() {
        _breedController.text = selected;
      });
    }
  }

  void _savePet() {
    if (!_formKey.currentState!.validate()) return;

    final calculatedAge = PetAgeHelper.formatAge(_birthDate);
    final calculatedStage = PetAgeHelper.lifeStage(_selectedSpecies, _birthDate);

    final newPet = Pet(
      id: widget.existingPet?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      species: _selectedSpecies,
      breed: _breedController.text.trim(),
      age: calculatedAge,
      lifeStage: calculatedStage,
      birthDate: _birthDate,
      weight: _weightController.text.trim(),
      gender: _selectedGender,
      photoLabel: _selectedPhoto,
      nextVet: widget.existingPet?.nextVet ?? 'Not scheduled',
    );

    Navigator.of(context).pop(newPet);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(widget.existingPet != null ? 'Edit Pet' : 'Add New Pet'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Photo Picker
              Center(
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
                      child: const PetIllustration(size: 88),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Profile Photo',
                      style: textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: _photoOptions.map((option) {
                        final selected = option == _selectedPhoto;
                        return ChoiceChip(
                          label: Text(option),
                          selected: selected,
                          selectedColor: AppColors.pastelGreen,
                          backgroundColor: AppColors.white,
                          onSelected: (_) {
                            setState(() {
                              _selectedPhoto = option;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Name
              _FieldLabel(label: 'Pet Name'),
              TextFormField(
                controller: _nameController,
                decoration: _inputDecoration('e.g. Bella'),
                validator: (value) =>
                    (value == null || value.trim().isEmpty)
                        ? 'Please enter a name'
                        : null,
              ),
              const SizedBox(height: 16),

              // Species
              _FieldLabel(label: 'Species'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _speciesOptions.map((species) {
                  final selected = species == _selectedSpecies;
                  return ChoiceChip(
                    label: Text(species),
                    selected: selected,
                    selectedColor: AppColors.pastelGreen,
                    backgroundColor: AppColors.white,
                    onSelected: (_) {
                      setState(() {
                        _selectedSpecies = species;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),

              // Breed (searchable)
              _FieldLabel(label: 'Breed'),
              TextFormField(
                controller: _breedController,
                readOnly: true,
                onTap: _openBreedSearch,
                decoration: _inputDecoration('Search or select breed').copyWith(
                  suffixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.sageGreen,
                  ),
                ),
                validator: (value) =>
                    (value == null || value.trim().isEmpty)
                        ? 'Please select a breed'
                        : null,
              ),
              const SizedBox(height: 16),

              // Date of Birth + Auto Age & Life Stage
              _FieldLabel(label: 'Date of Birth'),
              InkWell(
                onTap: _pickBirthDate,
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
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
                      Text(
                        DateFormat('MMM d, yyyy').format(_birthDate),
                        style: textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.softMint,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '${PetAgeHelper.formatAge(_birthDate)} • ${PetAgeHelper.lifeStage(_selectedSpecies, _birthDate)}',
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.sageGreen,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.calendar_today_rounded,
                            size: 18,
                            color: AppColors.sageGreen,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Weight
              _FieldLabel(label: 'Weight'),
              TextFormField(
                controller: _weightController,
                decoration: _inputDecoration('e.g. 12 kg'),
                validator: (value) =>
                    (value == null || value.trim().isEmpty)
                        ? 'Required'
                        : null,
              ),
              const SizedBox(height: 16),

              // Gender
              _FieldLabel(label: 'Gender'),
              Wrap(
                spacing: 10,
                children: _genderOptions.map((gender) {
                  final selected = gender == _selectedGender;
                  return ChoiceChip(
                    label: Text(gender),
                    selected: selected,
                    selectedColor: AppColors.pastelGreen,
                    backgroundColor: AppColors.white,
                    onSelected: (_) {
                      setState(() {
                        _selectedGender = gender;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 28),

              // Save Button
              SizedBox(
                width: double.infinity,
                height: 54,
                child: FilledButton(
                  onPressed: _savePet,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.sageGreen,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    'Save Pet',
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: AppColors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: AppColors.cardBorder),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: AppColors.cardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: AppColors.sageGreen, width: 1.5),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;

  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppColors.deepSage,
            ),
      ),
    );
  }
}

class _BreedSearchSheet extends StatefulWidget {
  final String species;
  final List<String> breeds;

  const _BreedSearchSheet({
    required this.species,
    required this.breeds,
  });

  @override
  State<_BreedSearchSheet> createState() => _BreedSearchSheetState();
}

class _BreedSearchSheetState extends State<_BreedSearchSheet> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = widget.breeds
        .where((b) => b.toLowerCase().contains(_query.toLowerCase()))
        .toList();

    return DraggableScrollableSheet(
      initialChildSize: 0.65,
      minChildSize: 0.45,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            16,
            20,
            MediaQuery.of(context).viewInsets.bottom + 16,
          ),
          child: Column(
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
                'Select ${widget.species} Breed',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 12),
              TextField(
                autofocus: true,
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Search breeds...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(color: AppColors.cardBorder),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(color: AppColors.cardBorder),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: filtered.length + (_query.trim().isNotEmpty ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == filtered.length && _query.trim().isNotEmpty) {
                      return ListTile(
                        leading: const Icon(
                          Icons.add_circle_outline_rounded,
                          color: AppColors.sageGreen,
                        ),
                        title: Text('Use "${_query.trim()}"'),
                        onTap: () => Navigator.of(context).pop(_query.trim()),
                      );
                    }
                    final breed = filtered[index];
                    return ListTile(
                      title: Text(breed),
                      trailing: const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.warmGrey,
                      ),
                      onTap: () => Navigator.of(context).pop(breed),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
