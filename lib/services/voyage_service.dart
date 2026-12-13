import '../models/destination.dart';
import '../models/utilisateur.dart';
import '../models/voyage.dart';

class VoyageService {
  static List<Utilisateur> utilisateurs = [
    Utilisateur(
      nom: 'Rabah Belaid',
      email: 'rabah@courriel.com',
      motDePasse: '12345678',
    ),
  ];

  static Utilisateur? utilisateurConnecte;

  static bool connecter(String email, String motDePasse) {
    for (Utilisateur u in utilisateurs) {
      if (u.email == email && u.motDePasse == motDePasse) {
        utilisateurConnecte = u;
        return true;
      }
    }
    return false;
  }

  static bool inscrire(Utilisateur nouvel) {
    for (Utilisateur u in utilisateurs) {
      if (u.email == nouvel.email) {
        return false;
      }
    }
    utilisateurs.add(nouvel);
    utilisateurConnecte = nouvel;
    return true;
  }

  static List<Destination> destinations = [
    Destination(
      nom: 'Lisbonne',
      pays: 'Portugal',
      jours: 7,
      prix: 890,
      categorie: 'Ville',
      description: 'Vol + hôtel inclus. Quartiers historiques, miradouros et gastronomie locale.',
      note: 4.8,
      avis: 312,
      image: 'assets/images/lisbonne.jpg',
      volInclus: true,
      populaire: true,
      itineraire: [
        'Arrivée — Hôtel Baixa',
        'Alfama & Miradouros — Visite guidée',
        'Belém — Tour et monastère',
        'Excursion à Sintra',
        'Bairro Alto — Soirée fado',
        'Plage de Cascais',
        'Départ',
      ],
    ),
    Destination(
      nom: 'Kyoto',
      pays: 'Japon',
      jours: 10,
      prix: 1640,
      categorie: 'Ville',
      description: 'Temples, jardins zen, quartier de Gion et cuisine japonaise traditionnelle.',
      note: 4.9,
      avis: 528,
      image: 'assets/images/kyoto.jpg',
      volInclus: true,
      populaire: true,
      itineraire: [
        'Arrivée — Ryokan à Higashiyama',
        'Temple Kiyomizu-dera',
        'Forêt de bambous d\'Arashiyama',
        'Fushimi Inari — Mille torii',
        'Quartier de Gion',
        'Excursion à Nara',
        'Cours de cuisine japonaise',
        'Pavillon d\'or (Kinkaku-ji)',
        'Marché Nishiki',
        'Départ',
      ],
    ),
    Destination(
      nom: 'Tulum',
      pays: 'Mexique',
      jours: 5,
      prix: 720,
      categorie: 'Plage',
      description:
          'Plages de sable blanc, ruines mayas au bord de la mer et cénotes.',
      note: 4.7,
      avis: 245,
      image: 'assets/images/tulum.jpg',
      volInclus: true,
      populaire: true,
      itineraire: [
        'Arrivée — Hôtel en bord de mer',
        'Ruines mayas de Tulum',
        'Baignade dans les cénotes',
        'Journée plage et snorkeling',
        'Départ',
      ],
    ),
    Destination(
      nom: 'Porto',
      pays: 'Portugal',
      jours: 6,
      prix: 810,
      categorie: 'Ville',
      description:
          'Quartier de Ribeira, caves de porto et croisière sur le Douro.',
      note: 4.6,
      avis: 198,
      image: 'assets/images/porto.jpg',
      volInclus: false,
      populaire: false,
      itineraire: [
        'Arrivée — Hôtel Ribeira',
        'Visite des caves de porto',
        'Croisière sur le Douro',
        'Librairie Lello et centre historique',
        'Plage de Matosinhos',
        'Départ',
      ],
    ),
    Destination(
      nom: 'Chamonix',
      pays: 'France',
      jours: 5,
      prix: 1100,
      categorie: 'Montagne',
      description:
          'Randonnées au pied du Mont-Blanc, Aiguille du Midi et chalets.',
      note: 4.8,
      avis: 156,
      image: 'assets/images/chamonix.jpg',
      volInclus: false,
      populaire: false,
      itineraire: [
        'Arrivée — Chalet',
        'Téléphérique de l\'Aiguille du Midi',
        'Mer de Glace',
        'Randonnée au lac Blanc',
        'Départ',
      ],
    ),
  ];

  static List<Destination> parCategorie(String categorie) {
    if (categorie == 'Tendance') {
      return destinations.where((d) => d.populaire).toList();
    }
    return destinations.where((d) => d.categorie == categorie).toList();
  }

  static List<Destination> favoris = [
    destinations[0],
    destinations[1],
    destinations[2],
  ];

  static bool estFavori(Destination d) => favoris.contains(d);

  static void basculerFavori(Destination d) {
    if (favoris.contains(d)) {
      favoris.remove(d);
    } else {
      favoris.add(d);
    }
  }

  static List<Voyage> voyages = [
    Voyage(
      numero: 'VG-48213',
      destination: destinations[0],
      voyageurs: 2,
      dateDepart: DateTime(2027, 6, 14),
      typeChambre: 'Double — vue ville',
      statut: 'Confirmé',
    ),
    Voyage(
      numero: 'VG-51877',
      destination: destinations[1],
      voyageurs: 1,
      dateDepart: DateTime(2027, 10, 5),
      typeChambre: 'Double — vue ville',
      statut: 'Planifié',
    ),
  ];

  static String nouveauNumero() {
    int numero = 48213 + voyages.length + DateTime.now().second;
    return 'VG-$numero';
  }

  static void ajouterVoyage(Voyage voyage) {
    voyages.add(voyage);
  }

  static void modifierVoyage(Voyage ancien, Voyage nouveau) {
    int index = voyages.indexOf(ancien);
    if (index != -1) {
      voyages[index] = nouveau;
    }
  }

  static void supprimerVoyage(Voyage voyage) {
    voyages.remove(voyage);
  }

  static List<Voyage> voyagesAVenir() =>
      voyages.where((v) => v.estAVenir).toList();

  static List<Voyage> voyagesPasses() =>
      voyages.where((v) => !v.estAVenir).toList();
}
