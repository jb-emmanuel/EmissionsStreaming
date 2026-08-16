import 'package:flutter/foundation.dart';

import '../models/emission.dart';

class EmissionController extends ChangeNotifier {
  final List<Emission> _emissions = [];

  void loadEmissions() {
    if (_emissions.isNotEmpty) return;

    _emissions.addAll(const [
      Emission(
        id: '1',
        nom: 'Que des news',
        chaine: 'Radio 4',
        image: 'assets/images/news.png',
        description: 'Toute l’actualité expliquée simplement, avec les informations essentielles du jour.',
      ),
      Emission(
        id: '2',
        nom: 'Culture Live',
        chaine: 'Radio Horizon',
        image: 'assets/images/culture.png',
        description: 'Une émission consacrée à la culture, aux artistes et aux événements à ne pas manquer.',
      ),
      Emission(
        id: '3',
        nom: 'Sport Direct',
        chaine: 'Radio Sport',
        image: 'assets/images/sport.png',
        description: 'Résultats, analyses et débats autour de l’actualité sportive.',
      ),
      Emission(
        id: '4',
        nom: 'Tech & Code',
        chaine: 'Digital FM',
        image: 'assets/images/tech.png',
        description: 'Technologies, développement logiciel, innovation et tendances numériques.',
      ),
      Emission(
        id: '5',
        nom: 'Musique du soir',
        chaine: 'Radio Mélodie',
        image: 'assets/images/music.png',
        description: 'Une sélection musicale pour accompagner vos soirées en toute tranquillité.',
      ),
      Emission(
        id: '6',
        nom: 'Planète & Nature',
        chaine: 'Éco Radio',
        image: 'assets/images/nature.png',
        description: 'Environnement, climat, biodiversité et initiatives pour une planète durable.',
      ),
      Emission(
        id: '7',
        nom: 'Débat du jour',
        chaine: 'Radio Forum',
        image: 'assets/images/debat.png',
        description: 'Des échanges et points de vue autour des sujets qui font l’actualité.',
      ),
      Emission(
        id: '8',
        nom: 'Matin Détente',
        chaine: 'Good Morning FM',
        image: 'assets/images/morning.png',
        description: 'Une émission légère avec chroniques, musique et bonne humeur.',
      ),
    ]);

    notifyListeners();
  }

  List<Emission> getEmissions() => List.unmodifiable(_emissions);

  Emission? onEmissionSelected(Emission emission) {
    return _emissions.any((item) => item.id == emission.id) ? emission : null;
  }
}
