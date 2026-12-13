class Destination {
  String nom;
  String pays;
  int jours;
  double prix;
  String categorie;
  String description;
  double note;
  int avis;
  String image;
  bool volInclus;
  bool populaire;
  List<String> itineraire;

  Destination({
    required this.nom,
    required this.pays,
    required this.jours,
    required this.prix,
    required this.categorie,
    required this.description,
    required this.note,
    required this.avis,
    required this.image,
    required this.volInclus,
    required this.populaire,
    required this.itineraire,
  });
}
