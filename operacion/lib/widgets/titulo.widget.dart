import 'package:flutter/material.dart';

class TextTitulo extends StatelessWidget {
  final String texto;
  final Color? color;

  const TextTitulo({
    super.key,
    required this.texto,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        texto,
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: color ?? Color.fromARGB(255, 221, 159, 159),
        ),
      ),
    );
  }
}
