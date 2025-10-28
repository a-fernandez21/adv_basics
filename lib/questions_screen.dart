import 'package:adv_basics/answer_button.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/models/quiz_questions.dart';
import 'package:google_fonts/google_fonts.dart';


class QuestionsScreen extends StatefulWidget{
  const QuestionsScreen({super.key,required this.onSelectAnswer});
  
  final void Function(String answer) onSelectAnswer;
  
  @override
  State<QuestionsScreen> createState() {
    return _QuestionsScreen();
  }
}

class _QuestionsScreen extends State<QuestionsScreen>{
  var currentQuestionIndex = 0;

  void answerQuestion(String selectedanswer){
    widget.onSelectAnswer(selectedanswer); // llamo a la funcion que me pasan desde quiz.dart
    setState(() {
      currentQuestionIndex++;
    });
  }

  @override
  Widget build(context){
    final currentQuestion = questions[currentQuestionIndex];
    return SizedBox(
      width: double.infinity,
      child: Container(
      margin: EdgeInsets.all(40), // margen alrededor del contenedor
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch, // para que los botones ocupen todo el ancho
        children: [ // aqui tenemos una lista de widget)
          Text(
          currentQuestion.text,
          style: GoogleFonts.lato(
            color: const Color.fromARGB(255, 136, 215, 229),
            fontSize: 25,
            fontWeight: FontWeight.bold,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          ...currentQuestion.getshuffledAnswers().map((item){
            return AnswerButton(
              answerText: item, 
              onTap: (){ // cuando se pulsa el boton
                answerQuestion(item);
              },
              );
          }),
          // otra forma de hacerlo, es con un bucle for
          // for(int i=0; i<currentQuestion.answers.length; i++)
          //   AnswerButton(
          //     answerText: currentQuestion.answers[i], 
          //     onTap: () {
          //       print('Answer chosen: ${currentQuestion.answers[i]}');
          //     },
          //   ),
        ],
      ),
      ),
    );
  }
}