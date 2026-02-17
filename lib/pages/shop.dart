import 'package:flutter/material.dart';

class ShoppingEtVente extends StatefulWidget {
  const ShoppingEtVente({super.key});

  @override
  State<ShoppingEtVente> createState() => _ShoppingEtVenteState();
}

class _ShoppingEtVenteState extends State<ShoppingEtVente> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: Column(children: [Text("shopping")]));
  }
}
