import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  @override
  State<Homepage> createState() => _HomePageState();
}

class _HomePageState extends State<Homepage> {
  TextEditingController field1 = TextEditingController();
  TextEditingController field2 = TextEditingController();

  void printValue() {
    setState(() {
      field2.text = field1.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          SizedBox(height: 100,),
          TextField(
            controller: field1,
            decoration: InputDecoration(
              labelText: " Write something here ",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            style: ButtonStyle(),
            onPressed: printValue,
            child: Text("Enter ",style: TextStyle( color:const Color.fromARGB(255, 10, 68, 98)),),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: field2,
            decoration: InputDecoration(
              labelText: "The value will appear here ",
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}
