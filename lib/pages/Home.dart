import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // El "return" empieza aquí
      child: const Center(child: Text("bienvenido a la pagina principal ")),
    ); // <--- DEBE TERMINAR ASÍ: con ); (cierre del Container y punto y coma)
  }
}
