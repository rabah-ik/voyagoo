import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/voyage_service.dart';
import '../utils/couleurs.dart';
import 'itineraire.dart';

class PageDetail extends StatefulWidget {
  final Destination destination;

  const PageDetail(this.destination, {super.key});

  @override
  State<PageDetail> createState() => _PageDetailState();
}

class _PageDetailState extends State<PageDetail> {
  @override
  Widget build(BuildContext context) {
    Destination d = widget.destination;
    bool favori = VoyageService.estFavori(d);

    return Scaffold(
      backgroundColor: Couleurs.brunClair,
      appBar: AppBar(
        title: Text('voyagoo'),
        backgroundColor: Couleurs.brunClair,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(favori ? Icons.favorite : Icons.favorite_border),
            onPressed: () {
              setState(() {
                VoyageService.basculerFavori(d);
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    favori
                        ? '${d.nom} retirée des favoris'
                        : '${d.nom} ajoutée aux favoris',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                d.image,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 15),
            if (d.populaire)
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Couleurs.rose,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Populaire',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            SizedBox(height: 10),
            Text(
              '${d.nom}, ${d.pays}',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              '${d.jours} jours · ${d.volInclus ? 'Vol inclus' : 'Vol non inclus'}',
              style: TextStyle(fontSize: 16, color: Colors.white70),
            ),
            SizedBox(height: 5),
            Text(
              d.description,
              style: TextStyle(fontSize: 16, color: Colors.white),
            ),
            SizedBox(height: 15),
            Row(
              children: [
                Text(
                  '${d.prix.toInt()} \$ / pers.',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Spacer(),
                Icon(Icons.star, color: Colors.amber),
                Text(
                  ' ${d.note} (${d.avis} avis)',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
            SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Couleurs.brunFonce,
                  padding: EdgeInsets.all(15),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'La réservation arrive à la prochaine étape.',
                      ),
                    ),
                  );
                },
                child: Text(
                  'Réserver ce voyage',
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
            SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white),
                  padding: EdgeInsets.all(15),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PageItineraire(d, null),
                    ),
                  );
                },
                child: Text(
                  "Voir l'itinéraire",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
