import 'package:flutter/material.dart';

class Searchpage extends StatefulWidget {
  const Searchpage({super.key});

  @override
  State<Searchpage> createState() => _SearchpageState();
}

class _SearchpageState extends State<Searchpage> {
  TextEditingController controller = TextEditingController();
  String searchText = "";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Text(
            " Search for an item",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // Search Field
          TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Type your keyword..",
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.search),
            ),
            onChanged: (value) {
              setState(() {
                searchText = value;
              });
            },
          ),

          const SizedBox(height: 20),

          // Search Results
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: const Icon(Icons.star, color:const Color.fromARGB(255, 10, 68, 98),),
                  title: Text(
                    searchText.isEmpty
                        ? "Result "
                        : "Result: $searchText",
                  ),
                ),
              
              ],
            ),
          ),
        ],
      ),
    );
  }
}
