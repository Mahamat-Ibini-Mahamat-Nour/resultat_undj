import 'package:flutter/material.dart';
import '../models/module.dart';
import '../services/validation.dart';

/// Carte affichant le tableau des résultats d'un module.
class TableauResultat extends StatelessWidget {
  final Module module;

  const TableauResultat({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    // La moyenne est calculée une seule fois
    final moyenne = module.moyenneModule();

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Titre du module
            Text(
              module.nom,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            const SizedBox(height: 10),

            // Tableau des matières
            Table(
              border: TableBorder.all(color: Colors.black26),
              columnWidths: const {
                0: FlexColumnWidth(3),
                1: FlexColumnWidth(2),
                2: FlexColumnWidth(2),
                3: FlexColumnWidth(3),
              },
              children: [
                // En-têtes
                TableRow(
                  decoration: BoxDecoration(color: Colors.grey.shade300),
                  children: [
                    _cell("Matière", bold: true),
                    _cell("Note", bold: true),
                    _cell("Crédit", bold: true),
                    _cell("Statut", bold: true),
                  ],
                ),
                // Une ligne par matière
                for (final m in module.matieres)
                  TableRow(
                    children: [
                      _cell(m.nom),
                      _cell(m.noteFinale.toStringAsFixed(2)),
                      _cell(m.credit.toStringAsFixed(1)),
                      _cell(
                        Validation.statutMatiere(m, moyenne),
                        color: Validation.couleurStatut(m, moyenne),
                      ),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 10),

            // Moyenne du module
            Text(
              "Moyenne du module : ${moyenne.toStringAsFixed(2)}",
              style:
              const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // Une case du tableau
  Widget _cell(String text, {bool bold = false, Color? color}) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          color: color ?? Colors.black,
        ),
      ),
    );
  }
}