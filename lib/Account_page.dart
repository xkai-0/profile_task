import 'package:flutter/material.dart';

class Accountpage extends StatelessWidget {
  const Accountpage({super.key});

  @override
  Widget build(BuildContext context) {
   return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          CircleAvatar(
            radius: 50,
            backgroundColor:const Color.fromARGB(255, 10, 68, 98),
            child: Icon(Icons.person, size: 60, color:const Color.fromARGB(255, 10, 68, 98),),
          ),
          SizedBox(height: 20),
          Text("Username : kholoud", style: TextStyle(fontSize: 20)),
          SizedBox(height: 10),
          Text("Email: kholoud@email.com", style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}