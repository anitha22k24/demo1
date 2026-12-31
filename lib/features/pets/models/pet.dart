class Pet {
  final String id;
  final String name;
  final String species;
  final String breed;
  final String age;
  final String weight;
  final String gender;
  final String? photoLabel;
  final String nextVet;

  const Pet({
    required this.id,
    required this.name,
    required this.species,
    required this.breed,
    required this.age,
    required this.weight,
    required this.gender,
    this.photoLabel,
    this.nextVet = 'Not scheduled',
  });
}
