
import 'package:flutter/material.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
 return Center(
           child: 
          Container(
              padding: EdgeInsets.all(20),
              width: 300,
              height: 300,
              decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.7), // لون فاتح + شفاف
              borderRadius: BorderRadius.circular(20), // زوايا ناعمة
              boxShadow: [
              BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
            offset: Offset(0, 3),
                )
             ],
          ), 
            child:Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [ Icon(Icons.home, size: 80, color:  const Color.fromARGB(255, 10, 68, 98),),
             SizedBox(height: 20),
             
          Text("HELOO THIS IS HOME BAGE",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),textAlign:TextAlign.center,),
          SizedBox(height: 10),
          Padding(padding: EdgeInsets.symmetric(horizontal: 20, vertical: 5)
,
          child: 
          Text("HAPPY TO HAVE YOU IN OUR APPLICATION",
              style: TextStyle(fontSize: 16)),
          )] ),
      
      )
      );

     
  }
}
