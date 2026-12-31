import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../home/widgets/pet_illustration.dart';
import 'models/pet.dart';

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
  final _ageController = TextEditingController();
  final _weightController = TextEditingController();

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
      _ageController.text = pet.age;
      _weightController.text = pet.weight;
      _selectedSpecies = pet.species;
      _selectedGender = pet.gender;
      _selectedPhoto = pet.photoLabel ?? 'Default';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  void _savePet() {
    if (!_formKey.currentState!.validate()) return;

    final newPet = Pet(
      id: widget.existingPet?.id ??
          DateTime.now().millisecondsSinceEpoch.toString(),
      name: _nameController.text.trim(),
      species: _selectedSpecies,
      breed: _breedController.text.trim(),
      age: _ageController.text.trim(),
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

              // Breed
              _FieldLabel(label: 'Breed'),
              TextFormField(
                controller: _breedController,
                decoration: _inputDecoration('e.g. Labrador'),
                validator: (value) =>
                    (value == null || value.trim().isEmpty)
                        ? 'Please enter a breed'
                        : null,
              ),
              const SizedBox(height: 16),

              // Age & Weight row
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FieldLabel(label: 'Age'),
                        TextFormField(
                          controller: _ageController,
                          decoration: _inputDecoration('e.g. 3 yrs'),
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _FieldLabel(label: 'Weight'),
                        TextFormField(
                          controller: _weightController,
                          decoration: _inputDecoration('e.g. 12 kg'),
                          validator: (value) =>
                              (value == null || value.trim().isEmpty)
                                  ? 'Required'
                                  : null,
                        ),
                      ],
                    ),
                  ),
                ],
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
