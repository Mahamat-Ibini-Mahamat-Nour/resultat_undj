/// Fonctions d'aide de l'application.
class Helpers {
  /// Retourne la mention selon la moyenne générale.
  static String mention(double moyenne) {
    if (moyenne < 10) {
      return "AJOURNÉ";
    } else if (moyenne < 12) {
      return "PASSABLE";
    } else if (moyenne < 14) {
      return "ASSEZ BIEN";
    } else if (moyenne < 16) {
      return "BIEN";
    } else if (moyenne < 18) {
      return "TRÈS BIEN";
    } else {
      return "EXCELLENT";
    }
  }
}