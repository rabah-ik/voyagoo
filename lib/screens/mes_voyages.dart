import 'package:flutter/material.dart';

import '../models/voyage.dart';
import '../services/voyage_service.dart';
import '../utils/couleurs.dart';
import '../utils/format.dart';
import 'itineraire.dart';
import 'reservation.dart';

class PageMesVoyages extends StatefulWidget {
  const PageMesVoyages({super.key});

  @override
  State<PageMesVoyages> createState() => _PageMesVoyagesState();
}

class _PageMesVoyagesState extends State<PageMesVoyages> {
  void confirmerSuppression(Voyage voyage) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Confirmation'),
          content: Text(
            'Voulez-vous annuler votre voyage à ${voyage.destination.nom} ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  VoyageService.supprimerVoyage(voyage);
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Voyage à ${voyage.destination.nom} supprimé.',
                    ),
                  ),
                );
                Navigator.pop(context);
              },
              child: Text('Confirmer'),
            ),
          ],
        );
      },
    );
  }

  Widget carteStat(int nombre, String texte) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(
              '$nombre',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Couleurs.brunFonce,
              ),
            ),
            Text(texte, style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Voyage> voyages = VoyageService.voyages;

    return Scaffold(
      backgroundColor: Couleurs.turquoise,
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
                  color: Couleurs.brunFonce,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Mes voyages',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),
              Row(
                children: [
                  carteStat(VoyageService.voyagesAVenir().length, 'à venir'),
                  SizedBox(width: 12),
                  carteStat(VoyageService.voyagesPasses().length, 'passés'),
                ],
              ),
              SizedBox(height: 20),
              Expanded(
                child: voyages.isEmpty
                    ? Center(
                        child: Text(
                          'Aucun voyage réservé',
                          style: TextStyle(fontSize: 18),
                        ),
                      )
                    : ListView.builder(
                        itemCount: voyages.length,
                        itemBuilder: (context, index) {
                          Voyage v = voyages[index];
                          return Card(
                            margin: EdgeInsets.only(bottom: 12),
                            child: ListTile(
                              leading: CircleAvatar(
                                radius: 28,
                                backgroundImage: AssetImage(
                                  v.destination.image,
                                ),
                              ),
                              title: Text(
                                v.destination.nom,
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              subtitle: Text(
                                '${formaterPeriode(v.dateDepart, v.dateRetour)}\n'
                                '${v.voyageurs} voyageur(s) · ${v.total.toInt()} \$ · ${v.statut}',
                              ),
                              isThreeLine: true,
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(
                                      Icons.edit,
                                      color: Couleurs.brunFonce,
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              PageReservation(v.destination, v),
                                        ),
                                      ).then((value) {
                                        setState(() {});
                                      });
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete, color: Colors.red),
                                    onPressed: () {
                                      confirmerSuppression(v);
                                    },
                                  ),
                                ],
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PageItineraire(
                                      v.destination,
                                      v.dateDepart,
                                    ),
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
    );
  }
}
