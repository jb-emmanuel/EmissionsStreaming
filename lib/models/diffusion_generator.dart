import 'dart:math';

import 'diffusion.dart';

class DiffusionGenerator {
  final Random _random;

  DiffusionGenerator({Random? random}) : _random = random ?? Random();

  List<Diffusion> generate({int count = 5}) {
    final now = DateTime.now();

    return List.generate(count, (index) {
      final daysAgo = _random.nextInt(21);
      final hours = 8 + _random.nextInt(13);
      final minutes = _random.nextInt(4) * 15;
      final durationMinutes = 20 + _random.nextInt(101);

      final date = DateTime(
        now.year,
        now.month,
        now.day - daysAgo,
        hours,
        minutes,
      );

      return Diffusion(
        date: date,
        duree: Duration(minutes: durationMinutes),
      );
    });
  }
}
