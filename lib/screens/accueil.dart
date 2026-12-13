import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/voyage_service.dart';
import '../utils/couleurs.dart';
import 'connexion.dart';
import 'detail.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  @override
  Widget build(BuildContext context) {
    List<Destination> favoris = VoyageService.favoris;

    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/fond_accueil.jpg',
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Voyagoo',
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Couleurs.brunFonce,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.logout, color: Couleurs.brunFonce),
                        onPressed: () {
                          VoyageService.utilisateurConnecte = null;
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PageConnexion(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white70,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bonjour ${VoyageService.utilisateurConnecte!.nom}',
                          style: TextStyle(fontSize: 16),
                        ),
                        Text(
                          'Où pars-tu ensuite ?',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          '${favoris.length} destinations sauvegardées',
                          style: TextStyle(
                            fontSize: 16,
                            color: Couleurs.brunFonce,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Expanded(
                    child: favoris.isEmpty
                        ? Center(
                            child: Text(
                              'Aucune destination sauvegardée',
                              style: TextStyle(
                                fontSize: 18,
                                backgroundColor: Colors.white70,
                              ),
                            ),
                          )
                        : ListView.builder(
                            itemCount: favoris.length,
                            itemBuilder: (context, index) {
                              return Card(
                                color: Colors.white70,
                                margin: EdgeInsets.only(bottom: 12),
                                child: ListTile(
                                  leading: CircleAvatar(
                                    radius: 28,
                                    backgroundImage: AssetImage(
                                      favoris[index].image,
                                    ),
                                  ),
                                  title: Text(
                                    '${favoris[index].nom}, ${favoris[index].pays.toUpperCase()}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${favoris[index].jours} jours',
                                  ),
                                  trailing: Text(
                                    '${favoris[index].prix.toInt()} \$',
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
                                        builder: (context) =>
                                            PageDetail(favoris[index]),
                                      ),
                                    ).then((value) {
                                      setState(() {});
                                    });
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
