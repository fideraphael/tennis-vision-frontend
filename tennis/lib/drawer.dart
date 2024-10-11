import 'package:flutter/material.dart';
import 'session.dart';


class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Ink(
            color: Colors.white,
            child: const ListTile(
              title: Text(''),
            ),
          ),
          ListTile(
            title: const Text('Sessions'),
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SessionPage()),
              );
            }
          ),
        ],
      ),
    );
  }
}