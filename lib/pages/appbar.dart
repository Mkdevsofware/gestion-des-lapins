import 'package:flutter/material.dart';

// ici on met cece pour que flutter reconnaisse auto c est un appbar
PreferredSizeWidget buildMonappbar(
  BuildContext context,
  String titre,
  VoidCallback clicSurNotif,
) {
  return AppBar(
    elevation: 10,
    backgroundColor: Colors.green[700],
    // Le titre dégradé et arrondi
    flexibleSpace: Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    ),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
    ),
    title: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        Text(
          "La ferme de christian chega• ${DateTime.now().day}/${DateTime.now().month}",
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    ),
    actions: [
      IconButton(
        icon: const Icon(Icons.notifications_none, color: Colors.white),
        onPressed: clicSurNotif,
      ),
    ],
  );
}
