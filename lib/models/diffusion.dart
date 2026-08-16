class Diffusion {
  final DateTime date;
  final Duration duree;

  const Diffusion({
    required this.date,
    required this.duree,
  });

  String get dateFormatee {
    final d = date.day.toString().padLeft(2, '0');
    final m = date.month.toString().padLeft(2, '0');
    final h = date.hour.toString().padLeft(2, '0');
    final min = date.minute.toString().padLeft(2, '0');
    return '$d/$m/${date.year} à $h:$min';
  }

  String get dureeFormatee {
    final minutes = duree.inMinutes;
    final heures = minutes ~/ 60;
    final reste = minutes % 60;
    if (heures == 0) return '$reste min';
    return '$heures h ${reste.toString().padLeft(2, '0')} min';
  }
}
