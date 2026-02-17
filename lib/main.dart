import 'package:flutter/material.dart';
import 'package:projetelevage/pages/messagerie.dart';
import 'package:projetelevage/pages/sante.dart';
import 'package:projetelevage/pages/shop.dart';
import 'package:projetelevage/pages/accueil.dart';
import 'package:projetelevage/pages/notification.dart';
import 'package:projetelevage/pages/appbar.dart';
import 'package:projetelevage/pages/drawer.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: HomPage()));
}

class LoginEleveur extends StatefulWidget {
  const LoginEleveur({super.key});

  @override
  State<LoginEleveur> createState() => _LoginEleveurState();
}

class _LoginEleveurState extends State<LoginEleveur> {
  // --- ÉTAPE 1 : LES ESPIONS (Controllers) ---
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(
      // On utilise un Container pour mettre le DÉGRADÉ sur toute la page
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF1B5E20),
              Color(0xFFC8E6C9),
            ], // Vert Foncé vers Vert Clair
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(25.0),
              // --- ÉTAPE 2 : LA CARTE BLANCHE ---
              child: Card(
                elevation: 15,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 40,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // --- LOGO STYLE PRO ---
                      const CircleAvatar(
                        radius: 55,
                        backgroundColor: Color(0xFFE8F5E9),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.green,
                          child: Icon(
                            Icons.pets,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "RABBIT MANAGER",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const Text(
                        "Espace Éleveur Mk03",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 40),

                      // --- CHAMPS DE SAISIE STYLISÉS ---
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: 'Email de la ferme',
                          prefixIcon: const Icon(
                            Icons.email_outlined,
                            color: Colors.green,
                          ),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      TextField(
                        controller: _passController,
                        obscureText: true,
                        decoration: InputDecoration(
                          labelText: 'Mot de passe',
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                            color: Colors.green,
                          ),
                          filled: true,
                          fillColor: Colors.grey[100],
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // --- BOUTON AVEC LARGEUR TOTALE ---
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            // Ici on naviguera vers le dashboard plus tard
                            print("Connexion de : ${_emailController.text}");
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 5,
                          ),
                          child: const Text(
                            'SE CONNECTER',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),

                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Besoin d\'aide ? Contactez le support',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 23, 22, 26),
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      // --- 🔘 LE BOUTON FINAL (AJOUTÉ) ---
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: TextButton(
                          onPressed: () {
                            // --- NAVIGATION VERS CREER COMPTE ---
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const CreerCompte(),
                              ),
                            );
                          },

                          child: const Text(
                            "Déjà un compte ?  Cree un compte",
                            style: TextStyle(color: Colors.green),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CreerCompte extends StatefulWidget {
  const CreerCompte({super.key});

  @override
  State<CreerCompte> createState() => _CreerCompteState();
}

class _CreerCompteState extends State<CreerCompte> {
  // --- 🧠 LES ESPIONS (MÉMOIRE) ---
  final TextEditingController _nomComplet = TextEditingController();
  final TextEditingController _emailEleveur = TextEditingController();
  final TextEditingController _numeroTelephone = TextEditingController();
  final TextEditingController _nomville = TextEditingController();
  final TextEditingController _passEleveur = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1B5E20), Color(0xFFC8E6C9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                elevation: 10, // Augmenté pour plus de style
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(25), // Plus d'espace interne
                  child: Column(
                    children: [
                      // --- LOGO ---
                      const CircleAvatar(
                        radius: 55,
                        backgroundColor: Color(0xFFE8F5E9),
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.green,
                          child: Icon(
                            Icons.pets,
                            size: 50,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        "Créer un compte",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const Text(
                        "Rejoignez Rabbit Manager dès aujourd'hui !",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 30),

                      _Itemsaisirnom(
                        nom: "Nom complet",
                        controleur: _nomComplet,
                        icon: Icons.person_outline,
                      ),
                      _Itemsaisirnom(
                        nom: "Adresse email",
                        controleur: _emailEleveur,
                        icon: Icons.email_outlined,
                        clavier: TextInputType.emailAddress,
                      ),
                      _Itemsaisirnom(
                        nom: "Mot de passe",
                        controleur: _passEleveur,
                        icon: Icons.lock_outline,
                        modepasse: true,
                      ),
                      _Itemsaisirnom(
                        nom: "Numéro de téléphone",
                        controleur: _numeroTelephone,
                        icon: Icons.phone_outlined,
                        clavier: TextInputType.phone,
                      ),
                      _Itemsaisirnom(
                        nom: "Ville",
                        controleur: _nomville,
                        icon: Icons.location_city_outlined,
                      ),

                      const SizedBox(height: 10),

                      // --- 🔘 LE BOUTON FINAL (AJOUTÉ) ---
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green[700],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 5,
                          ),
                          onPressed: () {
                            // Action quand on clique : on affiche le nom dans la console
                            print("Compte créé pour : ${_nomComplet.text}");

                            // ICI : On pourra naviguer vers l'étape suivante !
                          },
                          child: const Text(
                            "CRÉER MON COMPTE",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),

                      TextButton(
                        onPressed: () {
                          // --- NAVIGATION VERS CREER COMPTE ---
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const LoginEleveur(),
                            ),
                          );
                        },
                        child: const Text(
                          "Déjà un compte ? Connectez-vous",
                          style: TextStyle(color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- TA FONCTION MAGIQUE ---
  Widget _Itemsaisirnom({
    required String nom,
    required IconData icon,
    required TextEditingController controleur,
    bool modepasse = false,
    TextInputType clavier = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15.0),
      child: TextField(
        controller: controleur,
        obscureText: modepasse,
        keyboardType: clavier,
        decoration: InputDecoration(
          labelText: nom,
          prefixIcon: Icon(icon, color: Colors.green),
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

class HomPage extends StatefulWidget {
  const HomPage({super.key});

  @override
  State<HomPage> createState() => _HomPageState();
}

class _HomPageState extends State<HomPage> {
  final pages = [
    Accueil(),
    SanteEtGestion(),
    Messagerie(),
    ShoppingEtVente(),
    Notifications(),
  ];
  final titres = ["ACCUEIL", "SANTÉ", "MESSAGES", "BOUTIQUE", "NOTIFICATIONS"];
  int indexpages = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildMonappbar(context, titres[indexpages], () {
        // VOICI L'ACTION QUI S'ÉXÉCUTE QUAND ON CLIQUE SUR LA CLOCHE
        setState(() {
          indexpages = 4; // On passe à la page Notifications
        });
      }),
      drawer: Mondrawer(),

      body: pages[indexpages],
      // Fin du body
      bottomNavigationBar: NavigationBar(
        selectedIndex: (indexpages > 3) ? 0 : indexpages,
        onDestinationSelected: (int index) {
          setState(() {
            indexpages = index;
          });
        },
        backgroundColor: Colors.blueGrey,
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: "accueil"),
          NavigationDestination(
            icon: Icon(Icons.health_and_safety),
            label: "sante",
          ),
          NavigationDestination(icon: Icon(Icons.message), label: "messagerie"),
          NavigationDestination(
            icon: Icon(Icons.add_shopping_cart),
            label: "shop",
          ),
        ],
      ),
    );
  }
}
