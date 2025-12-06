import 'package:flutter/material.dart';

class ExercisesScreen extends StatelessWidget {
  ExercisesScreen({super.key});

  final List<Map<String, dynamic>> exercises = [
    {
      "title": "تمرين التنفّس 4-7-8",
      "description": "تقنية تهدئة سريعة تساعد على التخلص من التوتر.",
      "steps": [
        "اجلس في وضع مريح.",
        "تنفّس عبر الأنف لمدة 4 ثوانٍ.",
        "احبس النفس لمدة 7 ثوانٍ.",
        "أخرج الهواء ببطء عبر الفم لمدة 8 ثوانٍ.",
        "كرّر العملية من 4 إلى 8 مرات."
      ]
    },
    {
      "title": "تمرين التنفّس العميق",
      "description": "يساعد على استرخاء العضلات وتقليل القلق.",
      "steps": [
        "خذ شهيق عميق من الأنف.",
        "احتفظ بالهواء لمدة 3 ثوانٍ.",
        "أخرج الزفير ببطء.",
        "ركّز على حركة صدرك وبطنك.",
        "كرّر لمدة دقيقتين."
      ]
    },
    {
      "title": "تمرين استرخاء العضلات",
      "description": "يساعد على تخفيف التوتر الجسدي والذهني.",
      "steps": [
        "شدّ عضلات اليد لمدة 5 ثوانٍ.",
        "أرخها ببطء.",
        "انتقل لعضلات الذراع ثم الكتف.",
        "كرّر مع مختلف عضلات الجسم.",
        "تنفّس ببطء أثناء ذلك."
      ]
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F2EF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF8CB7A8),
        title: const Text("تمارين الاسترخاء", style: TextStyle(color: Colors.white)),
      ),

      body: ListView.builder(
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: const Icon(Icons.air, color: Color(0xFF4A6A5A), size: 32),
              title: Text(
                exercises[index]["title"],
                style: const TextStyle(
                  color: Color(0xFF4A6A5A),
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              subtitle: Text(
                exercises[index]["description"],
                style: const TextStyle(fontSize: 14),
              ),
              trailing: const Icon(Icons.arrow_forward_ios, size: 18),
              onTap: () {
                Navigator.pushNamed(
                  context,
                  "/exerciseDetails",
                  arguments: exercises[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
