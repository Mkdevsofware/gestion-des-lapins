import 'package:flutter/material.dart';

class Mondrawer extends StatelessWidget {
  const Mondrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),

            child: Text("MENU"),
          ),
          ListTile(
            leading: Icon(Icons.account_box),
            title: Text("profit"),
            onTap: () {},
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("parametre"),
            onTap: () {},
          ),

          ListTile(
            leading: Icon(Icons.help_outline_outlined),
            title: Text("aide"),
            onTap: () {},
          ),

          ListTile(
            leading: Icon(Icons.close),
            title: Text("quitter"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
