import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget{

  const AnswerButton({
    super.key,
    required this.answerText,
    required this.onTap,
  });

  final String answerText; // donde almaceno el texto de la respuesta
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom( // estilo del boton
        padding: EdgeInsets.symmetric( // padding dentro del boton
          vertical:10,
          horizontal: 40,
        ),
        backgroundColor: const Color.fromARGB(255, 33, 1, 95),
        foregroundColor: Colors.white,
        side: BorderSide(
          color: const Color.fromARGB(255, 246, 245, 249),
          width: 2,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40), // bordes redondeados
          
        )
      ),
      child: Text(answerText,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 15,
        ),
      ),
    );
  }
}