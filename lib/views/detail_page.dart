import 'package:flutter/material.dart';

import '../models/diffusion.dart';
import '../models/diffusion_generator.dart';
import '../models/emission.dart';

class DetailPage extends StatelessWidget {
  final Emission emission;
  final List<Diffusion>? diffusions;

  const DetailPage({
    super.key,
    required this.emission,
    this.diffusions,
  });

  @override
  Widget build(BuildContext context) {
    // Les données sont préparées par le modèle/générateur, pas par l'affichage.
    final items = diffusions ?? const <Diffusion>[];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
        title: Text(emission.nom),
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Hero(
            tag: emission.id,
            child: Image.asset(
              emission.image,
              height: 280,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  emission.nom,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.radio, size: 19),
                    const SizedBox(width: 7),
                    Text(
                      emission.chaine,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(emission.description),
                const SizedBox(height: 22),
                Text(
                  'Diffusions récentes',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            ...items.map(
              (diffusion) => ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.amber,
                  child: Icon(Icons.volume_up, color: Colors.black),
                ),
                title: Text(diffusion.dateFormatee),
                subtitle: Text('Durée : ${diffusion.dureeFormatee}'),
              ),
            ),
        ],
      ),
    );
  }
}

// Fabrique la page de détail avec les diffusions produites par le modèle.
DetailPage createDetailPage(Emission emission) {
  final generated = DiffusionGenerator().generate(count: 5);
  return DetailPage(
    emission: emission,
    diffusions: generated,
  );
}
