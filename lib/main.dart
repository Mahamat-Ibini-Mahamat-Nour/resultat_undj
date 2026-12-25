import 'package:flutter/material.dart';
import 'models/matiere.dart';
import 'pages/accueil_page.dart';
import 'pages/apropos_page.dart';
import 'pages/choix_regime_page.dart';
import 'pages/resultat_page.dart';
import 'pages/saisie_notes_page_normal.dart';
import 'pages/saisie_notes_page_special.dart';

/// Point de départ de l'application.
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Résultat Undj',
      theme: ThemeData(primarySwatch: Colors.blue),
      // L'application démarre sur l'accueil
      initialRoute: '/',
      // Liste des pages de l'application
      routes: {
        '/': (context) => const AccueilPage(),
        '/choix': (context) => const ChoixRegimePage(),
        '/normal': (context) => const SaisieNotesPageNormal(),
        '/special': (context) => const SaisieNotesPageSpecial(),
        '/resultat': (context) {
          // Récupère la liste des matières saisies
          final args =
          ModalRoute.of(context)!.settings.arguments as List<Matiere>;
          return ResultatPage(matieres: args);
        },
        '/apropos': (context) => const AproposPage(),
      },
    );
  }
}