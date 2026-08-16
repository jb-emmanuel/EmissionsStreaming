import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

import '../../models/emission.dart';
import 'carte_emission.dart';

class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final ValueChanged<Emission> onTap;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 180,
      minSpacing: 14,
      children: [
        for (final emission in emissions)
          CarteEmission(
            emission: emission,
            onTap: () => onTap(emission),
          ),
      ],
    );
  }
}
