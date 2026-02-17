import 'package:flutter/material.dart';
import 'package:projetelevage/pages/appbar.dart';
import 'package:projetelevage/pages/drawer.dart';

class Notifications extends StatefulWidget {
  const Notifications({super.key});

  @override
  State<Notifications> createState() => _NotificationsState();
}

class _NotificationsState extends State<Notifications> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.green[700],
              child: Icon(Icons.notifications, color: Colors.white),
            ),
            title: Text("Croissement $index"),
            subtitle: Text("croisser la lapin 1 avec lapin2  $index"),
            trailing: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("il y a ${index + 1} jours"),
                Icon(Icons.notifications_active, color: Colors.green[700]),
              ],
            ),
          );
        },
      ),
    );
  }
}
