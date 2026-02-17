import 'package:flutter/material.dart';

import 'package:projetelevage/pages/appbar.dart';
import 'package:projetelevage/pages/drawer.dart';

class Messagerie extends StatefulWidget {
  const Messagerie({super.key});

  @override
  State<Messagerie> createState() => _MessagerieState();
}

class _MessagerieState extends State<Messagerie> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Padding(
          padding: EdgeInsets.all(20.0),
          child: Text(
            "Discussions avec les clients",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),
        // Ici tu mettras plus tard ta ListView des messages
        Center(child: Text("Aucun message pour le moment.")),
      ],
    );
  }
}
