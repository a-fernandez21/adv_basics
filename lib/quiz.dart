import 'package:adv_basics/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/questions_screen.dart';
import 'package:adv_basics/data/questions.dart';
import 'package:adv_basics/results_screen.dart';

class Quiz extends StatefulWidget{
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz>{
  List<String> selectedAnswers = [];
  var activeScreen = 'start-screen';
  
  void switchScreen(){ // cambia la pantalla activa
    setState(() {
      activeScreen = 'questions-screen';
    });
  }

  void chooseAnswer(String answer){ // recibe la respuesta seleccionada
    selectedAnswers.add(answer);

    // si ya ha respondido a todas las preguntas, es que ha terminado el quiz
    if(selectedAnswers.length == questions.length){ 
      setState(() {
        activeScreen = 'results-screen'; // cambia a la pantalla de resultados
      });
    }
  }
  void restartQuiz(){ // reinicia el quiz y vuelve a la pantalla de inicio 
      setState(() {
        selectedAnswers = [];
        activeScreen = 'start-screen';
      });
  }

  @override
  Widget build(context){
    Widget screenWidget = StartScreen(switchScreen);

    if(activeScreen == 'questions-screen'){ 
      screenWidget = QuestionsScreen(
        onSelectAnswer: chooseAnswer, // paso la funcion chooseAnswer como parametro
        );
    }else if(activeScreen == 'results-screen'){
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers, onRestart: restartQuiz,
        );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 163, 20, 241),
                Color.fromARGB(255, 190, 135, 226)
              ],   
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,
        ),
      ),
    );
  }
}