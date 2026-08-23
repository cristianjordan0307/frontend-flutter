import 'package:flutter/material.dart';
import 'persona_list_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    // Punto de entrada de la navegación: por ahora la app solo tiene
    // el módulo de personas, así que va directo al listado.
    return const PersonaListView();
  }
}
