import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {

 const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;

    final String name = args["name"];
    final String description = args["description"];
    final List symptoms = args["symptoms"];
    final List causes = args["causes"];
    final List treatment = args["treatment"];
    return Scaffold(
      backgroundColor: const Color(0xFFE8F2EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF8CB7A8),
        title: Text(name, style: const TextStyle(color: Colors.white)),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildCard("الوصف", [description]),
            buildCard("الأعراض الشائعة", symptoms),
            buildCard("الأسباب المحتملة", causes),
            buildCard("طرق العلاج", treatment),
          ],
        ),
      ),
    );
  }
  Widget buildCard(String title, List items) {
    return Container(
      width: 700,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A6A5A),
              )),
          const SizedBox(height: 10),

          ...items.map((e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text(
                  "- $e",
                  style: const TextStyle(fontSize: 16, height: 1.4),
                ),
              )),
        ],
      ),
    );
  }
}

