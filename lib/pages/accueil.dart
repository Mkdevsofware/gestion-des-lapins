import 'package:flutter/material.dart';
import 'package:projetelevage/pages/drawer.dart';

import 'package:projetelevage/pages/appbar.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class Lapin {
  String id;
  String sexe;
  String race;
  int poids;
  bool estmalade;
  bool hybride;

  Lapin({
    required this.id,
    required this.race,
    required this.sexe,
    required this.estmalade,
    this.poids = 0,
    this.hybride = false,
  });
}

Lapin lapin1 = Lapin(
  id: "lapin1",
  race: "nain",
  sexe: "femelle",
  estmalade: false,
  hybride: false,
);

class _AccueilState extends State<Accueil> {
  // --- 1. LE CERVEAU (Données brutes) ---
  List<Lapin> meslapins = [
    Lapin(
      id: "lapin1",
      race: "nain",
      sexe: "femelle",
      estmalade: false,
      hybride: false,
    ),
    Lapin(
      id: "lapin2",
      race: "géant",
      sexe: "mâle",
      estmalade: false,
      hybride: true,
    ),
    Lapin(
      id: "lapin3",
      race: "geant",
      sexe: "femelle",
      estmalade: true,
      hybride: false,
    ),
    Lapin(
      id: "lapin4",
      race: "nain",
      sexe: "mâle",
      estmalade: true,
      hybride: false,
    ),
    Lapin(
      id: "lapin5",
      race: "nain",
      sexe: "femelle",
      estmalade: false,
      hybride: true,
    ),
  ];
  int nbrmale = 2;
  int nbrfem = 52;
  int nbrgestante = 12;
  int nbrlapereaux = 2;

  int comptelesmales(String race) {
    return meslapins.where((l) => l.sexe == "male" && l.race == race).length;
  }

  int comptelesfemelles(String race) {
    return meslapins.where((l) => l.sexe == "femelle" && l.race == race).length;
  }

  int compterleshybrides() {
    return meslapins.where((l) => l.hybride).length;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // On passe à la page Notifications
      child:
          // // --- 2. LE CORPS ---
          Column(
            children: [
              // A. LE RÉSUMÉ DU CHEPTEL
              Card(
                margin: const EdgeInsets.all(15),
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: Container(
                  // 1. DÉCORATION : C'est ici que l'on met le dégradé
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      25,
                    ), // On arrondit le dégradé comme la carte
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFF0D47A1), // Bleu nuit profond (Sérieux)
                        Color(0xFF1B5E20), // Vert forêt (Ferme)
                        Color(0xFF4CAF50), // Vert herbe (Vie)
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        const Text(
                          "BILAN DU CHEPTEL",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                        const Divider(height: 25),

                        // ON UTILISE WRAP POUR ÉVITER L'ÉCRAN ROUGE
                        Wrap(
                          spacing: 20, // Espace entre les blocs
                          runSpacing: 20, // Espace si ça saute à la ligne
                          alignment: WrapAlignment.center,
                          children: [
                            _recapdeslapins(
                              "Mâles",
                              nbrmale,
                              Colors.blue,
                              Icons.male,
                            ),
                            _recapdeslapins(
                              "Femelles",
                              nbrfem,
                              Colors.pink,
                              Icons.female,
                            ),
                            _recapdeslapins(
                              "Gestantes",
                              nbrgestante,
                              Colors.orange,
                              Icons.pregnant_woman,
                            ),
                            _recapdeslapins(
                              "Lapereaux",
                              nbrlapereaux,
                              Colors.brown,
                              Icons.child_friendly,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // B. TITRE DE LA LISTE
              const SizedBox(height: 10),
              SizedBox(
                height: 130,
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  scrollDirection: Axis.horizontal,

                  children: [
                    _comptera(
                      "Compteur des nains",
                      "nain",
                      Colors.purple,
                      Icons.filter_vintage,
                    ),
                    _comptera(
                      "Compteur des géants",
                      "géant",
                      Colors.teal,
                      Icons.apartment,
                    ),
                    _comptera(
                      "Compteur des hybrides",
                      "hybride",
                      Colors.red,
                      Icons.merge_type,
                    ),
                    _comptera(
                      "Compteur des malades",
                      "malade",
                      Colors.black,
                      Icons.healing,
                    ),
                  ],
                ),
              ),

              // C. LA LISTE DES LAPINS (Ici on peut faire un ListView.builder plus tard
              // 1. L'ÉLASTIQUE
              Expanded(
                child: ListView.builder(
                  // 2. LA MACHINE COMPTE LES LAPINS
                  itemCount: meslapins.length,
                  itemBuilder: (context, index) {
                    // 3. ON ATTRAPE LE LAPIN N°index
                    final lapin = meslapins[index];

                    // 4. ON DESSINE LA CARTE POUR CE LAPIN
                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 8,
                      ),
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: ListTile(
                        leading: const Icon(Icons.pets, color: Colors.green),
                        title: Text(
                          "ID : ${lapin.id} (${lapin.race})",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          "Sexe : ${lapin.sexe == "male" ? "Mâle" : "Femelle"} • Malade : ${lapin.estmalade ? "Oui" : "Non"}",
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        // --- ÉTAPE SUIVANTE : LE CLIC ---
                        onTap: () {
                          print("Cliqué sur le lapin : ${lapin.id}");
                        },
                      ),
                    ); // Fin de la Card
                  }, // Fin du itemBuilder
                ), // Fin de la ListView.builder
              ), // Fin de l'Expanded
            ], // Fin des enfants du Column
          ),
    ); // Fin du Scaffold
  } // Fin du build

  // --- 3. L'USINE À STATISTIQUES (Helper Method) ---
  Widget _recapdeslapins(
    String titre,
    int valeur,
    Color couleur,
    IconData icone,
  ) {
    return Container(
      width: 110, // On donne une largeur fixe pour que ce soit aligné
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: couleur.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Icon(icone, color: couleur, size: 28),
          const SizedBox(height: 5),
          Text(
            valeur.toString(),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: couleur,
            ),
          ),
          Text(
            titre,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    );
  }

  Widget _comptera(String text, String race, Color couleur, IconData icone) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // Coins arrondis
        border: Border.all(
          color: couleur.withOpacity(0.3),
          width: 2,
        ), // Bordure colorée fine
        boxShadow: [
          BoxShadow(
            color: couleur.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      width: 110,
      margin: const EdgeInsets.only(right: 15),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icone, color: couleur, size: 28),
          const SizedBox(height: 5),
          Text(
            "$text : $race",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: couleur,
            ),
          ),
          Row(
            children: [
              const Icon(Icons.male_rounded, size: 16),
              Text("${comptelesmales(race)}"),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.female_rounded, size: 16),
              Text("${comptelesfemelles(race)}"),
            ],
          ),
        ],
      ),
    );
  }
}
