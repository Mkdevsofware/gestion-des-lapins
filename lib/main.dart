import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: CreerCompte()),
  );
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

  @override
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
                            color: Colors.green[700],
                            fontSize: 13,
                          ),
                        ),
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
                            print("Compte créé pour :  ");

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
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Déjà un compte ? Se connecter",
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
}

class CreerCompte extends StatefulWidget {
  const CreerCompte({super.key});

  @override
  State<CreerCompte> createState() => _CreerCompteState();
}

class _CreerCompteState extends State<CreerCompte> {
  final TextEditingController _nomFerme = TextEditingController();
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
            // Dégradé
            colors: [
              Color(0xFF1B5E20),
              Color(0xFFC8E6C9),
            ], // Liste de couleurs (Vert Pro)
            begin: Alignment.topCenter, // Commence en haut
            end: Alignment.bottomCenter, // Finit en bas
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(11),
                  child: Column(
                    children: [
                      CircleAvatar(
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
                      Text(
                        "Créer un compte",
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1B5E20),
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "Rejoignez Rabbit Manager dès aujourd'hui !",
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 30),
                      _Itemsaisirnom(
                        nom: "Nom complet",
                        controleur: _nomFerme,
                        icon: Icons.person_outline,
                        clavier: TextInputType.text,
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
                        nom: "Numero de téléphone",
                        controleur: _numeroTelephone,
                        icon: Icons.phone_outlined,
                        clavier: TextInputType.phone,
                      ),
                      _Itemsaisirnom(
                        nom: "ville",
                        controleur: _nomville,
                        icon: Icons.location_city_outlined,
                        clavier: TextInputType.text,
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

  Widget _Itemsaisirnom({
    required String nom,
    required IconData icon,
    required TextEditingController controleur,
    bool modepasse = false,
    TextInputType clavier = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20.0),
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
