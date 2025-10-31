import 'package:flutter/material.dart';

class Escuela extends StatelessWidget {
  const Escuela({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      // El "return" empieza aquí
      child: const Center(child: Text("bienvenido a la pagina de escuela ")),
    ); // <--- DEBE TERMINAR ASÍ: con ); (cierre del Container y punto y coma)
  }
}
