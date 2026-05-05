import 'package:flutter/material.dart';
import 'package:operacion/widgets/titulo.widget.dart';

class SumaPages extends StatefulWidget {
  const SumaPages({Key? key}) : super(key: key);

  @override
  _SumaPagesState createState() => _SumaPagesState();
}

class _SumaPagesState extends State<SumaPages> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  double resultado = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextTitulo(
          texto: "Suma",
          color: Colors.pink,
        ),
        TextField(
          controller: num1,
          decoration: const InputDecoration(
            labelText: "Número 1",
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: 10),
        TextField(
          controller: num2,
          decoration: const InputDecoration(
            labelText: "Número 2",
            border: OutlineInputBorder(),
          ),
        ),
        SizedBox(height: 10),
        ElevatedButton(onPressed: sumar, child: Text("Sumar")),
        SizedBox(
          height: 10,
        ),
        Center(child: Text("Resultado : $resultado")),
      ],
    );
  }

  void sumar() {
    double n1 = double.parse(num1.text);
    double n2 = double.parse(num2.text);
    setState(() {
      resultado = n1 + n2;
    });

    print(resultado);
  }
}
