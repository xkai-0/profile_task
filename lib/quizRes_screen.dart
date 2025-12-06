import 'package:flutter/material.dart';

class QuizResult extends StatelessWidget {
  const QuizResult({super.key});
  String getResMsg(int score){
    if (score <= 7 ){
      return "مؤشرات التوتر لديك منخفضة. وضعك العام مستقر، حاول الاستمرار في عادات صحية جيدة 🌿";
    } 
    else if (score <=13 ){
       return "مستوى توتر متوسط. انتبه لنمط نومك وتنفس بعمق، قد تحتاج لبعض الاسترخاء.";
    }
    else if (score <=18) {
       return "مستوى توتر مرتفع. من الأفضل أن تقلل الضغط وتمارس تمارين الاسترخاء يومياً.";

    }
    else{
        return "مستوى التوتر لديك عالي جداً ⚠️\nقد تحتاج لدعم أكبر أو استشارة مختص إذا استمر الوضع.";
    }
  }


  @override
  Widget build(BuildContext context) {
    final int totalScore = ModalRoute.of(context)!.settings.arguments as int ;
    return Scaffold(
      backgroundColor:  const Color(0xFFE8F2EF),
        appBar: AppBar(
          backgroundColor: const Color(0xFF8CB7A8),
          title: const Text(
            "نتيجة الاختبار",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(24),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "نتيجة اختبارك",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A6A5A),

                  ),
                ),

                const SizedBox(height: 20,),

                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 8,
                        spreadRadius: 1,
                      )
                    ],
                  ),
                  child: Text(
                    "$totalScore /20 ",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF4A6A5A),

                    ),
                  ),
                ),
                SizedBox(height: 30,),
                Text(
                  getResMsg(totalScore),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    height: 1.6,
                    color: Color(0xFF4A6A5A),

                  ),
                ),
                SizedBox(height: 40 ,),
                ElevatedButton
                (
                  onPressed: (){
                     Navigator.pushReplacementNamed(context, "/quiz"); //يرجع الصفحة الي قبل من الصفر 
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF4A6A5A),
                    padding: EdgeInsets.symmetric(horizontal: 30 , vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  
                   child: Text(
                    "اعادة الاختبار",
                   style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                   ),
                   )
                ),
              ],
            ),
          ),
          ),
    );


  }}