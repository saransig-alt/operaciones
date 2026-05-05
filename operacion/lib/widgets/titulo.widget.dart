import 'package:flutter/material.dart';

class TextTitulo extends StatelessWidget {
  final String texto; 

  const TextTitulo({
    super.key,
    required this.texto,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        texto, 
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}


