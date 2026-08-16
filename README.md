# Application d'émissions de streaming — Flutter MVC

Projet réalisé à partir de l'Activité n°1 du cours **Développement Mobile — Niveau Approfondi**.

## 1. Objectif

L'application permet :
- d'afficher une grille responsive d'émissions de streaming ;
- d'afficher pour chaque émission son image, son nom et sa chaîne ;
- d'ouvrir une page de détail au clic ;
- d'utiliser une animation `Hero` entre la grille et le détail ;
- d'afficher une liste de diffusions générées de façon aléatoire avec date, durée et icône de volume ;
- d'afficher une `BottomNavigationBar` avec Accueil, Recherche et Profil.

## 2. Architecture MVC

```text
lib/
├── main.dart
├── models/
│   ├── emission.dart
│   ├── diffusion.dart
│   └── diffusion_generator.dart
├── controllers/
│   └── emission_controller.dart
└── views/
    ├── home_page.dart
    ├── detail_page.dart
    └── widgets/
        ├── grille_emissions.dart
        └── carte_emission.dart
```

### Modèle
Le dossier `models/` contient les données et la logique métier :
- `Emission` : données d'une émission ;
- `Diffusion` : date et durée d'une diffusion ;
- `DiffusionGenerator` : génération des diffusions aléatoires.

Les modèles ne dépendent pas des widgets Flutter.

### Vue
Le dossier `views/` contient uniquement l'affichage :
- `HomePage` : écran principal ;
- `DetailPage` : écran de détail ;
- `GrilleEmissions` : grille responsive ;
- `CarteEmission` : carte visuelle d'une émission.

La vue reçoit les données et déclenche les callbacks d'interaction.

### Contrôleur
`EmissionController` coordonne les données de l'application. Il charge les émissions, expose la liste et traite la sélection d'une émission. Il n'effectue aucun affichage et n'appelle pas `Navigator.push`.

## 3. Dépendance

Le projet utilise le package `responsive_grid`, conformément à l'énoncé.

La commande équivalente est :

```bash
flutter pub add responsive_grid
```

## 4. Installation

Pré-requis :
- Flutter installé ;
- Android Studio ou VS Code ;
- un émulateur Android/iOS ou un appareil physique.

Depuis le dossier du projet :

```bash
flutter pub get
flutter run
```

## 5. Tests

Lancer :

```bash
flutter test
```

Les tests vérifient notamment :
- le chargement des émissions par le contrôleur ;
- la génération du nombre attendu de diffusions.

## 6. Schéma des échanges MVC

```text
                 ┌──────────────────────┐
                 │       UTILISATEUR    │
                 └──────────┬───────────┘
                            │ clic
                            ▼
                 ┌──────────────────────┐
                 │        VIEW          │
                 │ HomePage / DetailPage│
                 └──────────┬───────────┘
                            │ callback
                            ▼
                 ┌──────────────────────┐
                 │     CONTROLLER       │
                 │ EmissionController   │
                 └──────────┬───────────┘
                            │ lit / sélectionne
                            ▼
                 ┌──────────────────────┐
                 │        MODEL         │
                 │ Emission / Diffusion │
                 │ DiffusionGenerator   │
                 └──────────┬───────────┘
                            │ données
                            ▼
                 ┌──────────────────────┐
                 │        VIEW          │
                 │ affichage actualisé  │
                 └──────────────────────┘
```

## 7. Remarque

Les boutons Recherche, Vue liste et Profil sont présents conformément à l'énoncé ; leur implémentation complète n'est pas requise pour cette activité.
