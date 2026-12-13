import 'destination.dart';

class Voyage {
  String numero;
  Destination destination;
  int voyageurs;
  DateTime dateDepart;
  String typeChambre;
  String statut;

  Voyage({
    required this.numero,
    required this.destination,
    required this.voyageurs,
    required this.dateDepart,
    required this.typeChambre,
    required this.statut,
  });

  DateTime get dateRetour => dateDepart.add(Duration(days: destination.jours));

  double get total {
    double supplement = 0;
    if (typeChambre == 'Double — vue mer') {
      supplement = 150;
    } else if (typeChambre == 'Suite') {
      supplement = 400;
    }
    return destination.prix * voyageurs + supplement;
  }

  bool get estAVenir => dateDepart.isAfter(DateTime.now());
}
