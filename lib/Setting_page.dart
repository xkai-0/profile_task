import 'package:flutter/material.dart';

class Settingpage extends StatelessWidget {
  const Settingpage({super.key});

  @override
  Widget build(BuildContext context) {
      return ListView(
      padding: const EdgeInsets.all(20),
      children: const [
        ListTile(
          leading: Icon(Icons.language, color: const Color.fromARGB(255, 10, 68, 98),),
          title: Text("Language"),
          subtitle: Text("Englis"),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.notifications, color: const Color.fromARGB(255, 10, 68, 98),),
          title: Text("Notifications"),
          subtitle: Text("Enabled"),
        ),
        Divider(),
        ListTile(
          leading: Icon(Icons.security, color:const Color.fromARGB(255, 10, 68, 98),),
          title: Text("Privacy"),
          subtitle: Text(" your account is secure"),
        ),
      ],
    );
  }

}