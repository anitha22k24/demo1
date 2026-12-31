import 'package:flutter/material.dart';
import '../../pets/models/pet.dart';

class DailyCareItem {
  final String category; // Feeding, Walking, Grooming, Playtime
  final String title;
  final String subtitle;
  final IconData icon;
  bool done;

  DailyCareItem({
    required this.category,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.done = false,
  });
}

class DailyRoutineGenerator {
  DailyRoutineGenerator._();

  static List<DailyCareItem> generateFor(Pet pet) {
    final stage = pet.lifeStage;
    final species = pet.species;

    if (species == 'Cat') {
      return [
        DailyCareItem(
          category: 'Feeding',
          title: stage == 'Kitten' ? 'Kitten Wet & Dry Meals' : 'Balanced Cat Meals',
          subtitle: stage == 'Kitten'
              ? '3 small portions • 8 AM, 1 PM, 6 PM'
              : 'Morning & evening • Fresh water',
          icon: Icons.restaurant_rounded,
        ),
        DailyCareItem(
          category: 'Walking',
          title: 'Indoor Exploration / Harness Walk',
          subtitle: stage == 'Senior' ? '10 mins gentle stroll' : '15 mins active roaming',
          icon: Icons.directions_walk_rounded,
        ),
        DailyCareItem(
          category: 'Grooming',
          title: 'Coat Brushing & Dental Check',
          subtitle: '10 mins • Reduces hairballs',
          icon: Icons.content_cut_rounded,
        ),
        DailyCareItem(
          category: 'Playtime',
          title: 'Feather Wand & Chase Play',
          subtitle: stage == 'Kitten' ? '20 mins high-energy play' : '15 mins interactive play',
          icon: Icons.sports_baseball_rounded,
        ),
      ];
    }

    if (species == 'Bird' || species == 'Rabbit' || species == 'Other') {
      return [
        DailyCareItem(
          category: 'Feeding',
          title: '$species Fresh Diet & Water',
          subtitle: 'Morning & evening • Species-specific portion',
          icon: Icons.restaurant_rounded,
        ),
        DailyCareItem(
          category: 'Walking',
          title: 'Supervised Out-of-Enclosure Time',
          subtitle: '20 mins safe exploration',
          icon: Icons.directions_walk_rounded,
        ),
        DailyCareItem(
          category: 'Grooming',
          title: 'Gentle Coat / Feather & Habitat Care',
          subtitle: '10 mins daily check',
          icon: Icons.content_cut_rounded,
        ),
        DailyCareItem(
          category: 'Playtime',
          title: 'Foraging & Enrichment Play',
          subtitle: '15 mins mental stimulation',
          icon: Icons.sports_baseball_rounded,
        ),
      ];
    }

    // Default: Dog (tailored by lifeStage)
    final walkDuration = stage == 'Puppy'
        ? '15 mins gentle walk'
        : stage == 'Senior'
            ? '20 mins low-impact walk'
            : '35 mins brisk walk';

    final mealNote = stage == 'Puppy'
        ? '3 puppy meals • 8 AM, 1 PM, 6 PM'
        : stage == 'Senior'
            ? '2 senior-formula meals • Joint support'
            : '2 balanced meals • ${pet.weight} portion';

    final playNote = stage == 'Puppy'
        ? '15 mins short fetch & training'
        : stage == 'Senior'
            ? '15 mins puzzle toy enrichment'
            : '25 mins fetch & park socialization';

    return [
      DailyCareItem(
        category: 'Feeding',
        title: 'Daily Meals & Hydration',
        subtitle: mealNote,
        icon: Icons.restaurant_rounded,
      ),
      DailyCareItem(
        category: 'Walking',
        title: 'Morning & Evening Walks',
        subtitle: walkDuration,
        icon: Icons.directions_walk_rounded,
      ),
      DailyCareItem(
        category: 'Grooming',
        title: 'Brush Coat & Dental Care',
        subtitle: '10 mins • ${pet.breed} coat care',
        icon: Icons.content_cut_rounded,
      ),
      DailyCareItem(
        category: 'Playtime',
        title: 'Active Play & Enrichment',
        subtitle: playNote,
        icon: Icons.sports_baseball_rounded,
      ),
    ];
  }
}
