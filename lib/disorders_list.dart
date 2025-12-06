import 'package:flutter/material.dart';


class DisordersScreen extends StatelessWidget {
  DisordersScreen({super.key});

  // ------------------ بيانات الأمراض ------------------
  final List<Map<String, dynamic>> disorders = [
    {
      "name": "الاكتئاب",
      "description":
          "اضطراب نفسي يسبب شعورًا دائمًا بالحزن وفقدان الاهتمام وصعوبة أداء الأنشطة اليومية.",
      "symptoms": [
        "الحزن المستمر",
        "فقدان الشغف والمتعة",
        "اضطرابات النوم",
        "تغير الشهية",
        "التعب وانخفاض الطاقة",
        "الشعور بالذنب أو انعدام القيمة"
      ],
      "causes": [
        "عوامل وراثية",
        "اختلال في كيمياء الدماغ",
        "الصدمات النفسية",
        "الضغوطات الحياتية الشديدة"
      ],
      "treatment": [
        "العلاج السلوكي المعرفي",
        "الأدوية المضادة للاكتئاب",
        "ممارسة الرياضة",
        "الدعم الاجتماعي"
      ]
    },

    {
      "name": "اضطراب القلق",
      "description":
          "حالة من الخوف أو التوتر المستمر تؤثر على التركيز والنوم والسلوك اليومي.",
      "symptoms": [
        "التوتر المستمر",
        "خفقان القلب",
        "الدوخة",
        "التعرق المفرط",
        "اضطرابات النوم",
        "صعوبة التركيز"
      ],
      "causes": [
        "التوتر الشديد",
        "عوامل وراثية",
        "اضطرابات في الناقلات العصبية",
        "الصدمات"
      ],
      "treatment": [
        "العلاج السلوكي المعرفي",
        "تقنيات الاسترخاء والتنفس",
        "ممارسة الرياضة",
        "الأدوية المهدئة عند الحاجة"
      ]
    },

    {
      "name": "الوسواس القهري",
      "description":
          "أفكار مزعجة ومتكررة تؤدي إلى القيام بسلوكيات قهرية لا يمكن السيطرة عليها.",
      "symptoms": [
        "أفكار ملحّة ومتكررة",
        "تكرار السلوكيات مثل الغسل أو الفحص",
        "القلق عند عدم تنفيذ السلوك",
        "التنظيم المبالغ فيه",
        "الخوف من التلوث"
      ],
      "causes": [
        "عوامل بيولوجية",
        "تغير في كيمياء الدماغ",
        "الوراثة",
        "الضغوطات النفسية"
      ],
      "treatment": [
        "العلاج السلوكي المعرفي",
        "الأدوية المضادة للوسواس",
        "تقليل الضغوط اليومية",
        "الدعم الأسري"
      ]
    },

    {
      "name": "اضطراب الهلع",
      "description":
          "نوبات مفاجئة من الخوف الشديد مصحوبة بأعراض جسدية مثل ضيق التنفس والخفقان.",
      "symptoms": [
        "خفقان القلب الشديد",
        "ضيق التنفس",
        "الإحساس بالاختناق",
        "التعرق والرجفان",
        "الخوف من الموت",
        "الدوخة"
      ],
      "causes": [
        "التوتر الشديد",
        "العوامل الوراثية",
        "اضطرابات الدماغ",
        "تجارب مخيفة سابقة"
      ],
      "treatment": [
        "تقنيات التنفس العميق",
        "العلاج السلوكي المعرفي",
        "الأدوية المهدئة",
        "تجنب المنبهات مثل الكافيين"
      ]
    },

    {
      "name": "الرهاب الاجتماعي",
      "description":
          "خوف شديد من التفاعل مع الآخرين بسبب القلق من الحكم أو الانتقاد.",
      "symptoms": [
        "الخوف من التحدث أمام الآخرين",
        "الرجفة والتعرق",
        "خفقان القلب",
        "تجنب المناسبات الاجتماعية",
        "الخجل المفرط"
      ],
      "causes": [
        "تجارب محرجة سابقة",
        "الوراثة",
        "قلة الثقة بالنفس",
        "البيئة الأسرية الصارمة"
      ],
      "treatment": [
        "العلاج السلوكي المعرفي",
        "تعزيز الثقة بالنفس",
        "التدريب التدريجي على المواجهة",
        "الأدوية عند الحاجة"
      ]
    },

    {
      "name": "اضطراب ثنائي القطب",
      "description":
          "اضطراب يسبب تغيّرات حادة في المزاج بين نوبات اكتئاب ونوبات هوس.",
      "symptoms": [
        "نوبات اكتئاب",
        "نوبات هوس (طاقة ونشاط زائد)",
        "سلوكيات اندفاعية",
        "قلة النوم",
        "تشتت الانتباه"
      ],
      "causes": [
        "عوامل وراثية قوية",
        "اختلال في كيمياء الدماغ",
        "ضغوطات قوية",
        "مشاكل نفسية سابقة"
      ],
      "treatment": [
        "مثبّتات المزاج",
        "العلاج النفسي",
        "تنظيم النوم",
        "الدعم الأسري"
      ]
    },
  ];

  // ------------------ واجهة الصفحة ------------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F2EF),
      appBar: AppBar(
        backgroundColor: const Color(0xFF8CB7A8),
        title: const Text("الأمراض النفسية", style: TextStyle(color: Colors.white)),
      ),
      body: ListView.builder(
        itemCount: disorders.length,
        itemBuilder: (context , index){
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16,vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: ListTile(
              leading: const Icon(Icons.health_and_safety , color:Color(0xFF4A6A5A) ,),
              title: Text(
                disorders[index]["name"]!,
                  style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF4A6A5A),
                ),

              ),
              trailing: const Icon(Icons.arrow_forward_ios , size: 18, ),
              onTap: (){
                Navigator.pushNamed(
                  context,
                  "/details",
                  arguments :{
                    "name": disorders[index]["name"],
                    "description": disorders[index]["description"],
                    "symptoms": disorders[index]["symptoms"],
                    "causes": disorders[index]["causes"],
                    "treatment": disorders[index]["treatment"],

                  }
                   
                   );

              },
            ),
          );
        }
        ),

  );
  }
}
