import 'package:flutter/material.dart';

/// Menu latéral de l'application.
class MenuDrawer extends StatelessWidget {
  const MenuDrawer({super.key});

  // Construit un lien du menu
  Widget _lien(
      BuildContext context, IconData icone, String titre, String route) {
    return ListTile(
      leading: Icon(icone),
      title: Text(titre),
      onTap: () {
        Navigator.pop(context); // ferme le menu
        Navigator.pushNamed(context, route);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // En-tête du menu
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text('Menu',
                style: TextStyle(color: Colors.white, fontSize: 24)),
          ),
          // Les routes sont définies dans main.dart
          _lien(context, Icons.school, 'RÉGIME NORMAL', '/normal'),
          _lien(context, Icons.star, 'RÉGIME SPÉCIAL', '/special'),
          _lien(context, Icons.info, 'À PROPOS', '/apropos'),
        ],
      ),
    );
  }
}