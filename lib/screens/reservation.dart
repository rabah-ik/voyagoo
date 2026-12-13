import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../models/voyage.dart';
import '../services/voyage_service.dart';
import '../utils/couleurs.dart';
import '../utils/format.dart';
import 'confirmation.dart';

class PageReservation extends StatefulWidget {
  final Destination destination;
  final Voyage? voyageAModifier;

  const PageReservation(this.destination, this.voyageAModifier, {super.key});

  @override
  State<PageReservation> createState() => _PageReservationState();
}

class _PageReservationState extends State<PageReservation> {
  final _formKey = GlobalKey<FormState>();
  final _voyageursController = TextEditingController();
  DateTime dateDepart = DateTime.now().add(Duration(days: 30));
  String typeChambre = 'Double — vue ville';
  List<String> chambres = ['Double — vue ville', 'Double — vue mer', 'Suite'];

  @override
  void initState() {
    super.initState();
    if (widget.voyageAModifier != null) {
      _voyageursController.text = widget.voyageAModifier!.voyageurs.toString();
      dateDepart = widget.voyageAModifier!.dateDepart;
      typeChambre = widget.voyageAModifier!.typeChambre;
    } else {
      _voyageursController.text = '1';
    }
  }

  double calculerTotal() {
    int voyageurs = int.tryParse(_voyageursController.text) ?? 0;
    Voyage temporaire = Voyage(
      numero: '',
      destination: widget.destination,
      voyageurs: voyageurs,
      dateDepart: dateDepart,
      typeChambre: typeChambre,
      statut: '',
    );
    return temporaire.total;
  }

  void choisirDate() async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: dateDepart,
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );
    if (date != null) {
      setState(() {
        dateDepart = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Destination d = widget.destination;
    bool modification = widget.voyageAModifier != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(modification ? 'Modifier la réservation' : 'Réservation'),
        backgroundColor: Couleurs.brunFonce,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                child: ListTile(
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage(d.image),
                  ),
                  title: Text(
                    '${d.nom}, ${d.pays}',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    '${d.jours} jours · ${d.prix.toInt()} \$ / pers.',
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                'Détails du voyage',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15),
              TextFormField(
                controller: _voyageursController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Voyageurs',
                  hintText: 'Nombre de personnes',
                  prefixIcon: Icon(Icons.people),
                ),
                onChanged: (value) {
                  setState(() {});
                },
                validator: (value) {
                  int? nombre = int.tryParse(value ?? '');
                  if (nombre == null || nombre < 1 || nombre > 10) {
                    return 'Entrez un nombre entre 1 et 10';
                  }
                  return null;
                },
              ),
              SizedBox(height: 15),
              Card(
                child: ListTile(
                  leading: Icon(
                    Icons.calendar_today,
                    color: Couleurs.brunFonce,
                  ),
                  title: Text('Date de départ'),
                  subtitle: Text(formaterDate(dateDepart)),
                  trailing: Icon(Icons.edit),
                  onTap: choisirDate,
                ),
              ),
              SizedBox(height: 15),
              Text('Type de chambre', style: TextStyle(fontSize: 16)),
              SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: [
                  for (String chambre in chambres)
                    ChoiceChip(
                      label: Text(chambre),
                      selected: typeChambre == chambre,
                      onSelected: (selection) {
                        setState(() {
                          typeChambre = chambre;
                        });
                      },
                    ),
                ],
              ),
              SizedBox(height: 25),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Couleurs.rose,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text('Total', style: TextStyle(fontSize: 20)),
                    Spacer(),
                    Text(
                      '${calculerTotal().toInt()} \$',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Couleurs.brunFonce,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.all(15),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      if (modification) {
                        Voyage modifie = Voyage(
                          numero: widget.voyageAModifier!.numero,
                          destination: d,
                          voyageurs: int.parse(_voyageursController.text),
                          dateDepart: dateDepart,
                          typeChambre: typeChambre,
                          statut: widget.voyageAModifier!.statut,
                        );
                        VoyageService.modifierVoyage(
                          widget.voyageAModifier!,
                          modifie,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Réservation modifiée.')),
                        );
                        Navigator.pop(context);
                      } else {
                        Voyage nouveau = Voyage(
                          numero: VoyageService.nouveauNumero(),
                          destination: d,
                          voyageurs: int.parse(_voyageursController.text),
                          dateDepart: dateDepart,
                          typeChambre: typeChambre,
                          statut: 'Confirmé',
                        );
                        VoyageService.ajouterVoyage(nouveau);
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PageConfirmation(nouveau),
                          ),
                        );
                      }
                    }
                  },
                  child: Text(
                    modification
                        ? 'Enregistrer les modifications'
                        : 'Continuer vers le paiement',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
