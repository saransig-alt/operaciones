import 'package:flutter/material.dart';
import 'package:operacion/pages/operacion.page.dart';
import 'package:operacion/pages/operacion.page.dart';


class AppHome extends StatefulWidget {
  final String title;
  const AppHome({super.key, required this.title});

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int pagina = 0;

  List<OperacionPage> lista = [
    OperacionPage (TipoOperacion.suma, Color.fromARGB(255, 238, 204, 154)),
    OperacionPage (TipoOperacion.resta, Color.fromARGB(255, 186, 233, 215)),
    OperacionPage (TipoOperacion.multiplicacion, Color.fromARGB(255, 247, 137, 232)),
    OperacionPage (TipoOperacion.division, Color.fromARGB(255, 233, 81, 81)),

   ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                lista[pagina]
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: pagina,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            pagina = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.add),
            label: "Suma",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.remove),
            label: "Resta",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.close),
            label: "Multiplicacion",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: "Division",
          ),
        ],
      ),
    );
  }
}
