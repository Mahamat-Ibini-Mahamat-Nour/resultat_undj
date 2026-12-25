import '../models/matiere.dart';

/// Règles de calcul du système LMD.
class CalculNotes {
  /// Calcule la note finale d'une matière.
  /// tp == null signifie que la matière n'a pas de TP.
  static double noteFinale({
    required String regime, // "normal" ou "special"
    double? cc,
    double? tp,
    required double et1,
  }) {
    // Régime spécial : le CC ne compte pas
    if (regime == "special") {
      // Sans TP : examen seul. Avec TP : TP 20 % + examen 80 %
      return tp == null ? et1 : tp * 0.2 + et1 * 0.8;
    }

    // Régime normal : le CC est obligatoire
    if (cc == null) {
      throw ArgumentError("Le CC est obligatoire en régime normal");
    }

    // Sans TP : CC 30 % + examen 70 %
    // Avec TP : CC 20 % + TP 20 % + examen 60 %
    return tp == null
        ? cc * 0.3 + et1 * 0.7
        : cc * 0.2 + tp * 0.2 + et1 * 0.6;
  }

  /// Vrai à partir de 10. La petite marge évite les erreurs d'arrondi.
  static bool estValide(double note) => note >= 9.99999;

  /// Statut affiché pour une matière.
  static String statutMatiere(Matiere matiere, bool moduleValide) {
    if (estValide(matiere.noteFinale)) {
      return "VALIDÉE";
    } else if (moduleValide) {
      return "COMPENSÉE"; // note faible, mais module validé
    } else {
      return "NON VALIDÉE";
    }
  }
}