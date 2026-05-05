import 'package:flutter/material.dart';
import 'pages/resta.pages.dart';
import 'package:operacion/pages/suma.pages.dart';
import 'package:operacion/pages/division.pages.dart';
import 'package:operacion/pages/multiplicacion.pages.dart';

class AppHome extends StatefulWidget {
  const AppHome({super.key, required this.title});

  final String title;

  @override
  State<AppHome> createState() => _AppHomeState();
}

class _AppHomeState extends State<AppHome> {
  int pagina = 0;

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
                if (pagina == 0) const SumaPages(),
                if (pagina == 1) const RestaPages(),
                if (pagina == 2) const MultiplicacionPages(),
                if (pagina == 3) const DivisionPages(),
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
