class BreedCatalog {
  BreedCatalog._();

  static const Map<String, List<String>> breedsBySpecies = {
    'Dog': [
      'Golden Retriever',
      'Labrador Retriever',
      'German Shepherd',
      'French Bulldog',
      'Beagle',
      'Poodle',
      'Shih Tzu',
      'Dachshund',
      'Boxer',
      'Siberian Husky',
      'Corgi',
      'Mixed Breed',
    ],
    'Cat': [
      'Domestic Shorthair',
      'Persian',
      'Maine Coon',
      'Siamese',
      'Ragdoll',
      'British Shorthair',
      'Bengal',
      'Scottish Fold',
      'Sphynx',
      'Abyssinian',
    ],
    'Bird': [
      'Budgerigar (Budgie)',
      'Cockatiel',
      'Lovebird',
      'African Grey Parrot',
      'Canary',
      'Conure',
      'Macaw',
      'Finch',
    ],
    'Rabbit': [
      'Holland Lop',
      'Netherland Dwarf',
      'Mini Rex',
      'Lionhead',
      'Flemish Giant',
      'English Angora',
      'Dutch Rabbit',
    ],
    'Other': [
      'Syrian Hamster',
      'Guinea Pig',
      'Red-Eared Slider',
      'Leopard Gecko',
      'Betta Fish',
      'Mixed / Other',
    ],
  };

  static List<String> forSpecies(String species) {
    return breedsBySpecies[species] ?? breedsBySpecies['Other']!;
  }
}
