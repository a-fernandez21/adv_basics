import 'package:adv_basics/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/questions_summary.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:adv_basics/quiz.dart';

class ResultsScreen extends StatelessWidget {
  ResultsScreen({super.key, required this.chosenAnswers, required this.onRestart});
  
  final void Function() onRestart;

  final List<String> chosenAnswers; // lista de respuestas seleccionadas

  List<Map<String,Object>> getSummaryData(){ // devuelve una lista de mapas con la informacion de las preguntas y respuestas
    final List<Map<String,Object>> summary = [];
    
    for(var i = 0; i < chosenAnswers.length; i++){
      summary.add(
        {
        'question_index' : i,
        'question': questions[i].text,
        'correct_answer': questions[i].answers[0],
        'user_answer':chosenAnswers[i],
        },
      );
      
    }
    return summary;
  }
  

  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryData();
    final numTotalQuestions = questions.length;
    final numCorrectquestions = summaryData.where((data){
      return data['user_answer'] == data['correct_answer'];
    }).length;
    

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: EdgeInsets.all(40), // margen alrededor del contenedor
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You answered $numCorrectquestions out of $numTotalQuestions questions correctly!',
              style: GoogleFonts.lato(
                fontSize: 25,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                ),
            ),
            const SizedBox(height: 30),
            QuestionsSummary(getSummaryData()),
            const SizedBox(height: 30),
            TextButton(
              style: TextButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(40),
                ),
                side: const BorderSide(
                  color: Color.fromARGB(255, 246, 245, 249),
                  width: 2,
                ),
                backgroundColor: const Color.fromARGB(255, 33, 1, 95)
              ),
              onPressed: () {
                onRestart();
              },
              child: Text('Restart Quiz!',
                style: GoogleFonts.lato(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 23,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}