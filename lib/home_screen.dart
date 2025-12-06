import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


class HomeScreen  extends StatefulWidget {
  const HomeScreen ({super.key});

  @override
  State<HomeScreen > createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen > {
  int currentIndex  =0;
  String userName = "";
  Future<void> loadUserName() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  setState(() {
    userName = prefs.getString("username") ?? "ضيف";
  });
}

@override
void initState() {
  super.initState();
  loadUserName();
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       backgroundColor: Color(0xFFE8F2EF),
       appBar: AppBar(
        backgroundColor: const Color(0xFF8CB7A8),
        elevation: 0,
        title: Text("MindEase", style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold
           ),
        ),
     ),
       drawer: Drawer(
         child: ListView(
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                   color: Color(0xFF8CB7A8),
              ),
              child: Center(
                child:  
                Text(
                "القائمة",
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
           ),
            ListTile(
              leading: const Icon(Icons.home),
              title: Text("الصفحة الرئيسية", ),
              onTap: () {
                Navigator.pop(context);
              },
            ),
              ListTile(
              leading: const Icon(Icons.menu_book),
              title: Text("الأمراض النفسية"),
              onTap: () {
               Navigator.pushNamed(context, "/disorders");
              },
            ),

            ListTile(
              leading: const Icon(Icons.logout),
              title: Text("تسجيل الخروج"),
              onTap: () async {
              SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.remove("isLogged");
               Navigator.pushReplacementNamed(context, "/login");

              },
            ),

          ],

      ),
     ),
     body: Padding(
  padding: const EdgeInsets.all(20),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
        SizedBox(height: 80,),

      Text(
        "مرحباً  $userName في MindEase 🌿",
        style: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: Color(0xFF4A6A5A),
        ),
      ),

      const SizedBox(height: 20),

      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              spreadRadius: 1,
            )
          ],
        ),
        child: Text(
          " مساحتك الهادئة… لفهم ذاتك وعقلك \n ابدأ رحلتك نحو فهم صحتك النفسية ",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 18,
            height: 1.5,
            color: Color(0xFF4A6A5A),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      SizedBox(height: 30,),
      Center(child: 
              Icon(
              Icons.psychology,             
              size: 300,
              color: Color(0xFF4A6A5A).withOpacity(0.08),        ) ),
    ],
  ),
 ),
       bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: const Color(0xFF4A6A5A),
        unselectedItemColor: const Color.fromARGB(255, 168, 168, 168),
        backgroundColor: Colors.white,

          onTap: (index) {
    setState(() {
      currentIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacementNamed(context, "/home");
    }

    if (index == 1) {
       Navigator.pushNamed(context, "/quiz");
    }

    if (index == 2) {
      Navigator.pushNamed(context, "/exercises");
    }
          },
          items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "الرئيسية",
            
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.quiz),
            label: "الاختبار",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.self_improvement),
            label: "التمارين",
              ),
        ],
      ),
    );
  }
}