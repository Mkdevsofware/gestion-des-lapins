import 'package:flutter/material.dart';
import 'package:projetelevage/pages/appbar.dart';
import 'package:projetelevage/pages/drawer.dart';

class ShoppingEtVente extends StatefulWidget {
  const ShoppingEtVente({super.key});

  @override
  State<ShoppingEtVente> createState() => _ShoppingEtVenteState();
}

class _ShoppingEtVenteState extends State<ShoppingEtVente> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Fond gris clair
      appBar: buildMonappbar(context, "les matériels à vendre"),
      drawer: Mondrawer(),

      body: Column(children: [Text("shopping")]),
    );
  }
}
