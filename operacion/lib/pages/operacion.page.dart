import 'package:flutter/material.dart';
import 'package:operacion/widgets/titulo.widget.dart';

enum TipoOperacion { suma, resta, multiplicacion, division }

class OperacionPage extends StatefulWidget {
  TipoOperacion tipoOperacion;
  Color color;
  
  OperacionPage(this.tipoOperacion, this.color, { Key? key }) : super(key: key);

  @override
  _OperacionPageState createState() => _OperacionPageState();
}

class _OperacionPageState extends State<OperacionPage> {
  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();
  double resultado = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextTitulo(
          texto: recuperarTitulo(), 
          color: widget.color,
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
        ElevatedButton(
          onPressed: calcular,
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.color,  
          ),
          child: Text(recuperarBoton()),
        ),

        SizedBox(
          height: 10,
        ),
        Center(child: Text("Resultado : $resultado")),
      ],
    );
  }

  void calcular() {
    double n1 = double.parse(num1.text);
    double n2 = double.parse(num2.text);

    if(widget.tipoOperacion == TipoOperacion.suma){
    setState(() {resultado = n1 + n2; });
  }else if (widget.tipoOperacion == TipoOperacion.resta){
    setState(() {resultado = n1 - n2; });
  }
  else if (widget.tipoOperacion == TipoOperacion.multiplicacion){
    setState(() {resultado = n1 * n2; });
  }else{
    setState(() {resultado = n1 / n2; });
  }

  }
  String recuperarTitulo(){
    String titulo = "";
    switch(widget.tipoOperacion) {
      case TipoOperacion.suma:
      titulo = "SUMA";
      break;
      case TipoOperacion.resta:
      titulo = "RESTA";
      break;
      case TipoOperacion.multiplicacion:
      titulo = "MULTIPLICACIÓN";
      break;
      case TipoOperacion.division:
      titulo = "DIVISIÓN";
      break;
      
    }
    return titulo;
  }
  String recuperarBoton() {       
    String boton = "";
    switch (widget.tipoOperacion) {
      case TipoOperacion.suma:
        boton = "Sumar";
        break;
      case TipoOperacion.resta:
        boton = "Restar";
        break;
      case TipoOperacion.multiplicacion:
        boton = "Multiplicar";
        break;
      case TipoOperacion.division:
        boton = "Dividir";
        break;
    }
    return boton;
  }
}
