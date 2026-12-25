import 'package:flutter/material.dart';
import '../models/matiere.dart';
import '../services/calcul_notes.dart';

/// Saisie des notes en régime normal.
class SaisieNotesPageNormal extends StatefulWidget {
  const SaisieNotesPageNormal({super.key});

  @override
  State<SaisieNotesPageNormal> createState() => _SaisieNotesPageNormalState();
}

class _SaisieNotesPageNormalState extends State<SaisieNotesPageNormal> {
  final _formKey = GlobalKey<FormState>();
  final List<Matiere> matieres = []; // matières déjà ajoutées
  double totalCredits = 0;

  // Un contrôleur par champ de saisie
  final nomController = TextEditingController();
  final moduleController = TextEditingController();
  final ccController = TextEditingController();
  final tpController = TextEditingController();
  final et1Controller = TextEditingController();
  final creditController = TextEditingController();

  // Libère la mémoire quand la page est fermée
  @override
  void dispose() {
    nomController.dispose();
    moduleController.dispose();
    ccController.dispose();
    tpController.dispose();
    et1Controller.dispose();
    creditController.dispose();
    super.dispose();
  }

  // Convertit le texte en nombre (accepte "12,5" et "12.5")
  double? _nombre(String? texte) =>
      double.tryParse((texte ?? '').trim().replaceAll(',', '.'));

  // Une note doit être entre 0 et 20
  String? _validerNote(String? v) {
    final n = _nombre(v);
    if (n == null || !(n >= 0 && n <= 20)) return "Note entre 0 et 20";
    return null;
  }

  // Le TP peut rester vide
  String? _validerTp(String? v) =>
      (v ?? '').trim().isEmpty ? null : _validerNote(v);

  // Affiche un message en bas de l'écran
  void _message(String texte) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(texte)));
  }

  // Bouton "Suivant" : ajoute la matière à la liste
  void _ajouterMatiere() {
    if (!_formKey.currentState!.validate()) return;

    final credit = _nombre(creditController.text)!;
    if (totalCredits + credit > 30) {
      _message("Le total des crédits ne peut pas dépasser 30.");
      return;
    }

    final cc = _nombre(ccController.text)!;
    final tp = _nombre(tpController.text); // null si pas de TP
    final et1 = _nombre(et1Controller.text)!;

    setState(() {
      matieres.add(Matiere(
        nom: nomController.text.trim(),
        module: moduleController.text.trim(),
        noteFinale: CalculNotes.noteFinale(
            regime: "normal", cc: cc, tp: tp, et1: et1),
        credit: credit,
        regime: "normal",
        cc: cc,
        tp: tp,
        et1: et1,
      ));
      totalCredits += credit;
    });

    // Vide les champs pour la matière suivante
    _formKey.currentState!.reset();
    nomController.clear();
    moduleController.clear();
    ccController.clear();
    tpController.clear();
    et1Controller.clear();
    creditController.clear();
    _message("Matière ajoutée ($totalCredits / 30 crédits)");
  }

  // Bouton "Terminer" : affiche les résultats
  void _terminer() {
    if (totalCredits < 30) {
      _message("Le total doit être de 30 crédits (actuel : $totalCredits).");
      return;
    }
    Navigator.pushNamed(context, '/resultat', arguments: matieres);
  }

  // Construit un champ de saisie
  Widget _champ(TextEditingController controller, String label,
      {bool numerique = true, String? Function(String?)? validator}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        validator: validator,
        keyboardType: numerique
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        style: const TextStyle(fontSize: 20),
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  // Construit un lien du menu
  Widget _lienMenu(String titre, String route) {
    return ListTile(
      title: Text(titre, style: const TextStyle(fontSize: 20)),
      onTap: () {
        Navigator.pop(context); // ferme le menu
        Navigator.pushNamed(context, route);
      },
    );
  }

  // Construit un bouton coloré
  Widget _bouton(String texte, Color couleur, VoidCallback action) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: couleur,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
        textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      onPressed: action,
      child: Text(texte),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Saisie Notes - Normal"),
          backgroundColor: Colors.blue),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text("Menu",
                  style: TextStyle(fontSize: 24, color: Colors.white)),
            ),
            _lienMenu("Régime Normal", '/normal'),
            _lienMenu("Régime Spécial", '/special'),
            _lienMenu("À propos", '/apropos'),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _champ(nomController, "Nom matière",
                  numerique: false,
                  validator: (v) =>
                  (v ?? '').trim().isEmpty ? "Champ obligatoire" : null),
              _champ(moduleController, "Module (facultatif)",
                  numerique: false),
              _champ(ccController, "CC", validator: _validerNote),
              _champ(tpController, "TP (vide si aucun)", validator: _validerTp),
              _champ(et1Controller, "Examen", validator: _validerNote),
              _champ(creditController, "Crédit", validator: (v) {
                final n = _nombre(v);
                return n == null || !(n > 0) ? "Crédit invalide" : null;
              }),
              const SizedBox(height: 15),
              _bouton("Suivant", Colors.blue, _ajouterMatiere),
              const SizedBox(height: 20),
              _bouton("Terminer", Colors.green, _terminer),
            ],
          ),
        ),
      ),
    );
  }
}