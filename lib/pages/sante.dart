import 'package:flutter/material.dart';
import 'package:projetelevage/pages/appbar.dart';
import 'package:projetelevage/pages/drawer.dart';

class SanteEtGestion extends StatefulWidget {
  const SanteEtGestion({super.key});

  @override
  State<SanteEtGestion> createState() => _SanteEtGestionState();
}

class _SanteEtGestionState extends State<SanteEtGestion> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Fond gris clair
      appBar: buildMonappbar(context, "gestion de ma ferme"),
      drawer: Mondrawer(),
      body: Column(children: [Text("sante")]),
    );
  }
}
