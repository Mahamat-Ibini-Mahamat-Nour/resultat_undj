import 'package:flutter/material.dart';

/// Page de présentation de l'application.
class AproposPage extends StatelessWidget {
  const AproposPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("À propos"), backgroundColor: Colors.blue),
      // Défilement pour les petits écrans
      body: const Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                "Résultat Undj",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange),
              ),
              SizedBox(height: 25),
              Text(
                "Objectif",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              Text(
                "Aider les étudiants du système LMD à calculer rapidement "
                    "leurs résultats du semestre, en régime normal ou spécial : "
                    "moyennes, crédits validés, compensation et mention.",
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15),
              Text(
                "Les résultats sont indicatifs et ne remplacent pas "
                    "le relevé officiel.",
                style: TextStyle(fontSize: 14, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Text(
                "Mahamat Ibini Mahamat Nour\nÉtudiant en informatique",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.green),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}