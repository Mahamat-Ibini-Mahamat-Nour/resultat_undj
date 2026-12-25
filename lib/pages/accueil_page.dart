import 'package:flutter/material.dart';

/// Page d'accueil de l'application.
class AccueilPage extends StatelessWidget {
  const AccueilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Titre de bienvenue
            const Text(
              "BIENVENUE",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              "Résultat Undj",
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
            const SizedBox(height: 40),
            // Bouton vers le choix du régime
            ElevatedButton.icon(
              icon: const Icon(Icons.pan_tool, size: 28),
              label: const Text("Cliquez ici", style: TextStyle(fontSize: 24)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
                padding:
                const EdgeInsets.symmetric(horizontal: 50, vertical: 25),
              ),
              onPressed: () => Navigator.pushNamed(context, '/choix'),
            ),
          ],
        ),
      ),
    );
  }
}