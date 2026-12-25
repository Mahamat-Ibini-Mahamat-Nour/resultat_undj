import 'package:flutter/material.dart';
import '../widgets/menu_drawer.dart';

/// Page où l'étudiant choisit son régime.
class ChoixRegimePage extends StatelessWidget {
  const ChoixRegimePage({super.key});

  // Construit un bouton de régime
  Widget _bouton(
      BuildContext context, String texte, Color couleur, String route) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: couleur,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 25),
      ),
      onPressed: () => Navigator.pushNamed(context, route),
      child: Text(texte, style: const TextStyle(fontSize: 24)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Choix du régime"),
          backgroundColor: Colors.orange),
      drawer: const MenuDrawer(), // menu latéral
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _bouton(context, "RÉGIME NORMAL", Colors.green, '/normal'),
            const SizedBox(height: 30),
            _bouton(context, "RÉGIME SPÉCIAL", Colors.red, '/special'),
          ],
        ),
      ),
    );
  }
}