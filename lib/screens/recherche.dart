import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/voyage_service.dart';
import '../utils/couleurs.dart';
import 'detail.dart';

class PageRecherche extends StatefulWidget {
  const PageRecherche({super.key});

  @override
  State<PageRecherche> createState() => _PageRechercheState();
}

class _PageRechercheState extends State<PageRecherche> {
  String recherche = '';
  double budgetMax = 2000;
  bool volInclus = false;
  bool eco = false;

  List<Destination> resultats() {
    return VoyageService.destinations.where((d) {
      bool texteOk =
          d.nom.toLowerCase().contains(recherche.toLowerCase()) ||
          d.pays.toLowerCase().contains(recherche.toLowerCase()) ||
          d.categorie.toLowerCase().contains(recherche.toLowerCase());
      bool budgetOk = d.prix <= budgetMax;
      bool volOk = !volInclus || d.volInclus;
      bool ecoOk = !eco || d.prix < 900;
      return texteOk && budgetOk && volOk && ecoOk;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    List<Destination> liste = resultats();

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/fond_voyage.jpg',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          SafeArea(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'voyagoo',
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Couleurs.brunFonce,
                    ),
                  ),
                  SizedBox(height: 15),
                  TextField(
                    onChanged: (value) {
                      setState(() {
                        recherche = value;
                      });
                    },
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: 'Destination, pays, catégorie...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('Budget max', style: TextStyle(fontSize: 16)),
                            Spacer(),
                            Text(
                              '${budgetMax.toInt()} \$',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Couleurs.brunFonce,
                              ),
                            ),
                          ],
                        ),
                        Slider(
                          value: budgetMax,
                          min: 500,
                          max: 2000,
                          divisions: 15,
                          activeColor: Couleurs.brunFonce,
                          label: '${budgetMax.toInt()} \$',
                          onChanged: (value) {
                            setState(() {
                              budgetMax = value;
                            });
                          },
                        ),
                        Text(
                          'Filtrer les résultats',
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          children: [
                            FilterChip(
                              label: Text('Vol inclus'),
                              selected: volInclus,
                              onSelected: (valeur) {
                                setState(() {
                                  volInclus = valeur;
                                });
                              },
                            ),
                            FilterChip(
                              label: Text('Éco (moins de 900 \$)'),
                              selected: eco,
                              onSelected: (valeur) {
                                setState(() {
                                  eco = valeur;
                                });
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    '${liste.length} résultat(s)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      backgroundColor: Couleurs.brunFonce,
                    ),
                  ),
                  SizedBox(height: 10),
                  Expanded(
                    child: liste.isEmpty
                        ? Center(
                            child: Text(
                              'Aucun résultat',
                              style: TextStyle(
                                fontSize: 18,
                                backgroundColor: Colors.white70,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: liste.length,
                            itemBuilder: (context, index) {
                              Destination d = liste[index];
                              return Card(
                                margin: EdgeInsets.only(bottom: 10),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    radius: 26,
                                    backgroundImage: AssetImage(d.image),
                                  ),
                                  title: Text(
                                    '${d.nom}, ${d.pays}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${d.jours} jours · ${d.categorie}',
                                  ),
                                  trailing: Text(
                                    '${d.prix.toInt()} \$',
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Couleurs.brunFonce,
                                    ),
                                  ),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PageDetail(d),
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
