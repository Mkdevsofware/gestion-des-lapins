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
    return Scaffold(
      backgroundColor: Colors.grey[100], // Fond gris clair
      appBar: buildMonappbar(context, "mes messages"),
      drawer: Mondrawer(),
      body: Column(children: [Text("messagerie")]),
    );
  }
}
