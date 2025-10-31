import 'package:flutter/material.dart';
import 'package:menu_inferior/pages/Home.dart';
import 'package:menu_inferior/pages/Escuela.dart';
import 'package:menu_inferior/pages/Finanzas.dart';
import 'package:menu_inferior/pages/Trabajo.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int paginaActual = 0;

  final List<Widget> paginas = const [Home(), Escuela(), Finanzas(), Trabajo()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () => {},
          child: const Icon(Icons.add),
        ),
        appBar: AppBar(title: const Text('Material App Bar')),

        body: paginas[paginaActual],

        bottomNavigationBar: BottomNavigationBar(
          currentIndex: paginaActual,
          onTap: (index) {
            setState(() {
              paginaActual = index;
            });
          },

          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
            BottomNavigationBarItem(icon: Icon(Icons.school), label: 'escuela'),
            BottomNavigationBarItem(
              icon: Icon(Icons.business),
              label: 'trabajo',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calculate),
              label: 'finanzas',
            ),
          ],

          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.blue,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white70,
        ),
      ),
    );
  }
}
