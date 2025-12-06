import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'home_screen.dart';
import 'login_screen.dart';

class SplashScreen  extends StatefulWidget {
  const SplashScreen ({super.key});

  @override
  State<SplashScreen > createState() =>  _SplashScreenState();
}

class  _SplashScreenState extends State<SplashScreen > {
   void initState() {
    super.initState();
    checkLogin();
  }
   Future<void> checkLogin() async {
    await Future.delayed(const Duration(seconds: 3));

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool isLogged = prefs.getBool("isLogged") ?? false;

    if (!mounted) return;

    if (isLogged)
     {
             Navigator.pushReplacementNamed(context, "/home");
     } 
    else
     {
           Navigator.pushReplacementNamed(context, "/login");
     }
  }


  @override
  Widget build(BuildContext context) {
 return const Scaffold(
      backgroundColor: Color(0xFF8CB7A8),
 
 body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.psychology,             
              size: 90,
              color: Color(0xFF4A6A5A), 
            ),
            const SizedBox(height: 20),

            const Text(
              "Your Mind\nMatters",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 32,
                height: 1.2,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4A6A5A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}