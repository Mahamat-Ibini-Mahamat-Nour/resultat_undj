import 'matiere.dart';

class Module {
  final String nom;              // 🔹 Nom du module (ex: Mathématiques)
  final List<Matiere> matieres;  // 🔹 Liste des matières du module

  Module({
    required this.nom,
    required this.matieres,
  });

  // 🔹 Calcul de la moyenne du module
  double moyenneModule() {
    double totalPoints = 0;
    double totalCredits = 0;

    for (var m in matieres) {
      totalPoints += m.noteFinale * m.credit;
      totalCredits += m.credit;
    }

    return totalCredits > 0 ? totalPoints / totalCredits : 0;
  }

  // 🔹 Vérifie si le module est validé
  bool estValide() {
    return moyenneModule() >= 10;
  }
}
