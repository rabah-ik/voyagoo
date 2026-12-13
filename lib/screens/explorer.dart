import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/voyage_service.dart';
import '../utils/couleurs.dart';
import 'detail.dart';

class PageExplorer extends StatefulWidget {
  const PageExplorer({super.key});

  @override
  State<PageExplorer> createState() => _PageExplorerState();
}

class _PageExplorerState extends State<PageExplorer> {
  String categorie = 'Toutes';
  String recherche = '';
  List<String> categories = [
    'Toutes',
    'Tendance',
    'Plage',
    'Ville',
    'Montagne',
  ];

  List<Destination> destinationsFiltrees() {
    if (recherche.isNotEmpty) {
      return VoyageService.destinations
          .where(
            (d) =>
                d.nom.toLowerCase().contains(recherche.toLowerCase()) ||
                d.pays.toLowerCase().contains(recherche.toLowerCase()),
          )
          .toList();
    }
    if (categorie == 'Toutes') {
      return VoyageService.destinations;
    }
    return VoyageService.parCategorie(categorie);
  }

  @override
  Widget build(BuildContext context) {
    List<Destination> liste = destinationsFiltrees();

    return Scaffold(
      backgroundColor: Couleurs.brun,
      body: SafeArea(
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
                  color: Colors.white,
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
                  hintText: 'Où veux-tu aller ?',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
              SizedBox(height: 15),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (String c in categories)
                    ChoiceChip(
                      label: Text(c),
                      selected: categorie == c,
                      onSelected: (selection) {
                        setState(() {
                          categorie = c;
                        });
                      },
                    ),
                ],
              ),
              SizedBox(height: 15),
              Expanded(
                child: liste.isEmpty
                    ? Center(
                        child: Text(
                          'Aucune destination trouvée',
                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      )
                    : GridView.builder(
                        itemCount: liste.length,
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 300,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 0.8,
                        ),
                        itemBuilder: (context, index) {
                          Destination d = liste[index];
                          return Card(
                            clipBehavior: Clip.antiAlias,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PageDetail(d),
                                  ),
                                ).then((value) {
                                  setState(() {});
                                });
                              },
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Image.asset(
                                      d.image,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.all(8),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${d.nom}, ${d.pays}',
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        Text(
                                          '${d.prix.toInt()} \$ · ${d.jours} jours',
                                          style: TextStyle(
                                            color: Couleurs.brunFonce,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
