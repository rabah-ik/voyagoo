import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../utils/couleurs.dart';
import '../utils/format.dart';

class PageItineraire extends StatelessWidget {
  final Destination destination;
  final DateTime? dateDepart;

  const PageItineraire(this.destination, this.dateDepart, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Itinéraire — ${destination.nom}'),
        backgroundColor: Couleurs.brunFonce,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Image.asset(
            destination.image,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: destination.itineraire.length,
              itemBuilder: (context, index) {
                String date = '';
                if (dateDepart != null) {
                  DateTime jour = dateDepart!.add(Duration(days: index));
                  date = '${jour.day} ${mois[jour.month - 1]}';
                }
                return Card(
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Couleurs.brunFonce,
                      foregroundColor: Colors.white,
                      child: Text('${index + 1}'),
                    ),
                    title: Text(
                      'Jour ${index + 1}',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(destination.itineraire[index]),
                    trailing: Text(date),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
