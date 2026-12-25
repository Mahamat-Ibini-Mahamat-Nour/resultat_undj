import 'package:flutter/material.dart';
import '../models/matiere.dart';
import '../services/calcul_notes.dart';
import '../utils/helpers.dart';

/// Affiche les résultats du semestre.
class ResultatPage extends StatelessWidget {
  final List<Matiere> matieres;

  const ResultatPage({super.key, required this.matieres});

  // Moyenne pondérée par les crédits
  double _moyenne(List<Matiere> liste) {
    double points = 0;
    double credits = 0;
    for (final m in liste) {
      points += m.noteFinale * m.credit;
      credits += m.credit;
    }
    return credits > 0 ? points / credits : 0;
  }

  // Regroupe les matières par module.
  // Une matière sans module forme son propre groupe.
  Map<String, List<Matiere>> _regrouper() {
    final Map<String, List<Matiere>> modules = {};
    for (int i = 0; i < matieres.length; i++) {
      final nom = matieres[i].module.trim().toLowerCase();
      final cle = nom.isEmpty ? '#$i' : nom;
      modules.putIfAbsent(cle, () => []).add(matieres[i]);
    }
    return modules;
  }

  // Couleur selon le statut
  Color _couleurStatut(String statut) {
    if (statut == "VALIDÉE") return Colors.green;
    if (statut == "COMPENSÉE") return Colors.orange;
    return Colors.red;
  }

  // Une case du tableau
  DataCell _cellule(String texte, {Color? couleur}) {
    return DataCell(
      Text(
        texte,
        style: TextStyle(
          fontSize: 12,
          color: couleur,
          fontWeight: couleur == null ? FontWeight.normal : FontWeight.bold,
        ),
      ),
    );
  }

  // La carte d'un module : titre, tableau et moyenne
  Widget _carteModule(List<Matiere> liste) {
    final nom = liste.first.module.trim();
    final moyenne = _moyenne(liste);
    final moduleValide = CalculNotes.estValide(moyenne);

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              nom.isEmpty ? "Sans module" : nom,
              style: const TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue),
            ),
            const SizedBox(height: 5),
            // Défilement horizontal pour les petits écrans
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: DataTable(
                horizontalMargin: 6,
                columnSpacing: 12,
                border: TableBorder.all(color: Colors.grey, width: 0.5),
                columns: const [
                  DataColumn(label: Text("Matière")),
                  DataColumn(label: Text("Note")),
                  DataColumn(label: Text("Crédit")),
                  DataColumn(label: Text("Statut")),
                ],
                rows: liste.map((m) {
                  final statut =
                  CalculNotes.statutMatiere(m, moduleValide);
                  return DataRow(cells: [
                    _cellule(m.nom),
                    _cellule(m.noteFinale.toStringAsFixed(2)),
                    _cellule("${m.credit}"),
                    _cellule(statut, couleur: _couleurStatut(statut)),
                  ]);
                }).toList(),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              "Moyenne du module : ${moyenne.toStringAsFixed(2)}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final modules = _regrouper().values.toList();
    final moyenneGenerale = _moyenne(matieres);

    // Compte les crédits validés
    double totalCredits = 0;
    double creditsValides = 0;
    for (final liste in modules) {
      final moduleValide = CalculNotes.estValide(_moyenne(liste));
      for (final m in liste) {
        totalCredits += m.credit;
        if (moduleValide || CalculNotes.estValide(m.noteFinale)) {
          creditsValides += m.credit;
        }
      }
    }
    // Semestre validé : tous les crédits sont acquis
    if (CalculNotes.estValide(moyenneGenerale)) {
      creditsValides = totalCredits;
    }

    // Arrondi à 2 décimales, comme à l'affichage
    final arrondie = double.parse(moyenneGenerale.toStringAsFixed(2));
    final couleurMention = arrondie >= 14
        ? Colors.green
        : arrondie >= 10
        ? Colors.orange
        : Colors.red;

    const style = TextStyle(fontSize: 16, fontWeight: FontWeight.bold);

    return Scaffold(
      appBar: AppBar(
          title: const Text("Résultats du semestre"),
          backgroundColor: Colors.blue),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Text("Total Crédits Validés : $creditsValides / $totalCredits",
              style: style),
          const SizedBox(height: 8),
          Text("Moyenne Générale : ${moyenneGenerale.toStringAsFixed(2)}",
              style: style),
          const SizedBox(height: 8),
          Text("Mention : ${Helpers.mention(arrondie)}",
              style: style.copyWith(color: couleurMention)),
          const SizedBox(height: 15),
          ...modules.map(_carteModule),
        ],
      ),
    );
  }
}