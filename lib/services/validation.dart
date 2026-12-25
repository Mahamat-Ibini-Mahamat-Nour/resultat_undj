import 'package:flutter/material.dart';
import '../models/matiere.dart';
import '../utils/constantes.dart';
import 'calcul_notes.dart';

/// Statut d'une matière et couleur associée.
class Validation {
  // Détermine le statut d'une matière
  static String statutMatiere(Matiere m, double moyenneModule) {
    final moduleValide = CalculNotes.estValide(moyenneModule);
    return CalculNotes.statutMatiere(m, moduleValide);
  }

  // Couleur associée au statut
  static Color couleurStatut(Matiere m, double moyenneModule) {
    final statut = statutMatiere(m, moyenneModule);
    if (statut == "VALIDÉE") return Constantes.couleurValidee;
    if (statut == "COMPENSÉE") return Constantes.couleurCompensee;
    return Constantes.couleurNonValidee;
  }
}