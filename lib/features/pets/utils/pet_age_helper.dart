class PetAgeHelper {
  PetAgeHelper._();

  static int monthsBetween(DateTime birthDate, [DateTime? now]) {
    final current = now ?? DateTime.now();
    int months =
        (current.year - birthDate.year) * 12 + (current.month - birthDate.month);
    if (current.day < birthDate.day) {
      months -= 1;
    }
    return months < 0 ? 0 : months;
  }

  static String formatAge(DateTime birthDate, [DateTime? now]) {
    final totalMonths = monthsBetween(birthDate, now);
    if (totalMonths < 1) return '< 1 mo';
    if (totalMonths < 12) {
      return '$totalMonths ${totalMonths == 1 ? 'mo' : 'mos'}';
    }
    final years = totalMonths ~/ 12;
    final remMonths = totalMonths % 12;
    if (remMonths == 0) {
      return '$years ${years == 1 ? 'yr' : 'yrs'}';
    }
    return '$years ${years == 1 ? 'yr' : 'yrs'} $remMonths ${remMonths == 1 ? 'mo' : 'mos'}';
  }

  static String lifeStage(String species, DateTime birthDate, [DateTime? now]) {
    final months = monthsBetween(birthDate, now);
    switch (species) {
      case 'Dog':
        if (months < 12) return 'Puppy';
        if (months < 84) return 'Adult';
        return 'Senior';
      case 'Cat':
        if (months < 12) return 'Kitten';
        if (months < 120) return 'Adult';
        return 'Senior';
      case 'Bird':
        if (months < 6) return 'Chick';
        if (months < 60) return 'Adult';
        return 'Senior';
      case 'Rabbit':
        if (months < 6) return 'Kit';
        if (months < 60) return 'Adult';
        return 'Senior';
      default:
        if (months < 12) return 'Young';
        if (months < 72) return 'Adult';
        return 'Senior';
    }
  }
}
