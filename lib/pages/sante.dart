import 'package:flutter/material.dart';

class SanteEtGestion extends StatefulWidget {
  const SanteEtGestion({super.key});

  @override
  State<SanteEtGestion> createState() => _SanteEtGestionState();
}

class _SanteEtGestionState extends State<SanteEtGestion> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: Column(children: [Text("sante")]));
  }
}
