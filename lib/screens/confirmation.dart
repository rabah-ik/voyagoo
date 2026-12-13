import 'package:flutter/material.dart';

import '../models/voyage.dart';
import '../utils/couleurs.dart';
import '../utils/format.dart';
import 'itineraire.dart';

class PageConfirmation extends StatelessWidget {
  final Voyage voyage;

  const PageConfirmation(this.voyage, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Image.asset(
            'assets/images/fond_avion.jpg',
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(20),
              child: Container(
                padding: EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white70,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundColor: Colors.green,
                      child: Icon(Icons.check, size: 50, color: Colors.white),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Voyage confirmé !',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      '${voyage.destination.nom} · ${formaterPeriode(voyage.dateDepart, voyage.dateRetour)}',
                      style: TextStyle(fontSize: 16),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Numéro de confirmation ${voyage.numero}',
                      style: TextStyle(
                        color: Couleurs.brunFonce,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),
                    Card(
                      child: ListTile(
                        leading: Icon(Icons.flight, color: Couleurs.brunFonce),
                        title: Text(
                          voyage.destination.volInclus
                              ? 'Vol + hôtel'
                              : 'Hôtel',
                        ),
                        subtitle: Text(
                          '${voyage.voyageurs} voyageur(s) · ${voyage.typeChambre}',
                        ),
                        trailing: Text(
                          '${voyage.total.toInt()} \$',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Couleurs.brunFonce,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.all(15),
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PageItineraire(
                                voyage.destination,
                                voyage.dateDepart,
                              ),
                            ),
                          );
                        },
                        child: Text(
                          'Voir mon itinéraire',
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Couleurs.brunFonce,
                          padding: EdgeInsets.all(15),
                        ),
                        onPressed: () {
                          Navigator.popUntil(context, (route) => route.isFirst);
                        },
                        child: Text(
                          "Retour à l'accueil",
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
