import 'package:flutter/material.dart';

import '../controllers/emission_controller.dart';
import '../models/emission.dart';
import 'detail_page.dart';
import 'widgets/grille_emissions.dart';

class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({
    super.key,
    required this.controller,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    widget.controller.loadEmissions();
  }

  void _onEmissionTap(Emission emission) {
    final selected = widget.controller.onEmissionSelected(emission);
    if (selected == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => createDetailPage(selected),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.amber,
            foregroundColor: Colors.black,
            title: const Text(
              'Vos émissions en streaming',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
            leading: IconButton(
              tooltip: 'Rechercher',
              icon: const Icon(Icons.search),
              onPressed: () {},
            ),
            actions: [
              IconButton(
                tooltip: 'Vue liste',
                icon: const Icon(Icons.view_list),
                onPressed: () {},
              ),
            ],
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: widget.controller.getEmissions().isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : GrilleEmissions(
                      emissions: widget.controller.getEmissions(),
                      onTap: _onEmissionTap,
                    ),
            ),
          ),
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: _selectedIndex,
            onTap: (index) => setState(() => _selectedIndex = index),
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home),
                label: 'Accueil',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search),
                label: 'Recherche',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profil',
              ),
            ],
          ),
        );
      },
    );
  }
}
