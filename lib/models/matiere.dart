/// Modèle d'une matière saisie par l'étudiant.
class Matiere {
  final String nom;        // Nom de la matière
  final String module;     // Nom du module (vide si aucun)
  final double noteFinale; // Note calculée par CalculNotes
  final double credit;     // Crédits de la matière
  final String regime;     // "normal" ou "special"
  final double? cc;        // Contrôle continu (régime normal seulement)
  final double? tp;        // Travaux pratiques (null si pas de TP)
  final double et1;        // Note de l'examen

  Matiere({
    required this.nom,
    required this.module,
    required this.noteFinale,
    required this.credit,
    required this.regime,
    required this.et1,
    this.cc, // facultatif
    this.tp, // facultatif
  });
}