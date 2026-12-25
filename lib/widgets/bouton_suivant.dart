import 'package:flutter/material.dart';

/// Bouton "Suivant" réutilisable.
class ButtonSuivant extends StatelessWidget {
  final VoidCallback onPressed; // action au clic

  const ButtonSuivant({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.lightBlueAccent,
      ),
      onPressed: onPressed,
      child: const Text(
        'SUIVANT',
        style: TextStyle(fontSize: 18, color: Colors.white),
      ),
    );
  }
}