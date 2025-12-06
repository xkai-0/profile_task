import 'package:flutter/material.dart';


class QuizScreen  extends StatefulWidget {
  const QuizScreen ({super.key});

  @override
  State<QuizScreen > createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen > {
  int quesIndex =0; // بنخزن رقم السؤال الحالي من اول سؤال 
  int totalScore = 0;// الناتج 

  final List<Map <String , dynamic>> quiz =
  [
    {
      "ques":"السؤال 1 : اشعر بالتوتر بشكل متكرر",
      "answ": 
      [
        {"text": "  نادرًا " , "score" : 1},
        {"text": " احيانًا " , "score" : 2},
        {"text": "  غالبًا " , "score" : 3 },
        {"text": "  دائمًا " , "score" : 4},
        
      ]
    },
    {
      "ques":"السؤال 2 : اواجه صعوبة بالنوم " ,
      "answ" : 
      [
        {"text": " نادرًا" , "score" : 1},
        {"text": "احيانًا " , "score" : 2},
        {"text": "غالبًا " , "score" : 3 },
        {"text": "دائمًا " , "score" : 4},
       

      ],
    },
    {
      "ques":"السؤال 3 : افكر كثيرًا قبل النوم " ,
      "answ" : 
      [
        {"text": " نادرًا" , "score" : 1},
        {"text": "احيانًا " , "score" : 2},
        {"text": "غالبًا " , "score" : 3 },
        {"text": "دائمًا " , "score" : 4},
       

      ],
    },

    {
      "ques":"السؤال 4 : اشعر بالارهاق اغلب الوقت " ,
      "answ" : 
      [
        {"text": " نادرًا" , "score" : 1},
        {"text": "احيانًا " , "score" : 2},
        {"text": "غالبًا " , "score" : 3 },
        {"text": "دائمًا " , "score" : 4},
       

      ],
    },
    {
      "ques":"السؤال 5 : اشعر بالقلق تجاه المستقبل " ,
      "answ" : 
      [
        {"text": " نادرًا  " , "score" : 1},
        {"text": " احيانًا " , "score" : 2},
        {"text": " غالبًا  " , "score" : 3 },
        {"text": "  دائمًا " , "score" : 4},
       

      ],
    },


  ];
  void answerQues (int score){
    totalScore += score;
    if(quesIndex<quiz.length -1 ){
    setState(() {
      quesIndex++;
    });
    } else {
      Navigator.popAndPushNamed
      (
        context,
         "/quizRes",
         arguments: totalScore ,
         );
   }
    }
  


  @override
  Widget build(BuildContext context) {
    final currentQues = quiz[quesIndex] ;
   return Directionality(
  textDirection: TextDirection.rtl,
    child:  Scaffold(
      backgroundColor:const Color(0xFFE8F2EF), 
      appBar: AppBar(
        backgroundColor:const Color(0xFF8CB7A8), 
        title: Text("اختبار نفسي",style: TextStyle(color: Colors.white),),

      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              currentQues['ques'],
              
              style: TextStyle(
                color: Color(0xFF4A6A5A),
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30,),
            
            ...currentQues["answ"].map((answer){
              return Container(
                width: double.infinity,
                margin : EdgeInsets.only(bottom :15),
                child : ElevatedButton(
                   style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,        // خلفية الزر
                    foregroundColor: const Color(0xFF4A6A5A), // لون النص
                    elevation: 2,                          // ظل بسيط
                    padding: const EdgeInsets.all(16),     // حشوة داخلية
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16), // تدوير الحواف
                    ),
                  ),
                   onPressed: () => 
                    answerQues(answer["score"]), // نرسل نقاط الإجابة

                  child: Text(
                    answer["text"], // نص الخيار مثل "نادرًا"
                    style: const TextStyle(fontSize: 18),
                
                ),

              ),
            );
              

            }).toList(),
          ],
        ),
        
        
        
         ),

    )
    );
  }
}