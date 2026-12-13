import 'package:flutter/material.dart';

import '../utils/couleurs.dart';
import 'accueil.dart';
import 'explorer.dart';

class PagePrincipale extends StatefulWidget {
  const PagePrincipale({super.key});

  @override
  State<PagePrincipale> createState() => _PagePrincipaleState();
}

class _PagePrincipaleState extends State<PagePrincipale> {
  int indexActuel = 0;

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [PageAccueil(), PageExplorer()];

    return Scaffold(
      body: pages[indexActuel],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indexActuel,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Couleurs.brunFonce,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            indexActuel = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.explore), label: 'Explorer'),
        ],
      ),
    );
  }
}
