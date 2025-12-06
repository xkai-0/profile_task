import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';



class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final name = TextEditingController();
  final password = TextEditingController();

  Future <void> login() async {
    if (name.text.isEmpty ||password.text.isEmpty) return;
       SharedPreferences prefs  = await    SharedPreferences.getInstance();
       await prefs.setBool("isLogged",true);
       await prefs.setString("username", name.text);


       if(!mounted) return;

       Navigator.pushReplacementNamed(context, "/home");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF8CB7A8),
      body: Center(
        child:Column(
          children: [
              SizedBox(height: 70,),
              Icon(
              Icons.psychology,             
              size: 150,
              color: Color(0xFF4A6A5A), 
            ),
            SizedBox(height: 50,),
        
         Container(
          
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.symmetric(horizontal: 24),
          
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                spreadRadius: 1,
              )
            ],
            ),
            child: Column(
              mainAxisSize:MainAxisSize.min,
              children: [
                const Text(
                  "تسجيل الدخول",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A6A5A),
                  ),
                  ),
                   const SizedBox(height: 30),

              TextField(
                controller: name,
                decoration: InputDecoration(
                  labelText: " اسم المستخدم",
                  labelStyle: const TextStyle(color: Color(0xFF4A6A5A)),
                  filled: true,
                  fillColor: const Color(0xFFE8F2EF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
               const SizedBox(height: 12),

              
              TextField(
                controller: password,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "كلمة المرور",
                  labelStyle: const TextStyle(color: Color(0xFF4A6A5A)),
                  filled: true,
                  fillColor: const Color(0xFFE8F2EF),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: (30)),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A6A5A),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    )
                  ), 
                  child: const Text(" تسجيل الدخول",
                   style: TextStyle(fontSize: 18, color: Colors.white),
                  )),
              ),
             

        
            ],
          ),
        ),
      
      ])),
      
    );
  }
}

    
    
  