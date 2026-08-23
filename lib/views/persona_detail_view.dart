import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/persona_model.dart';
import 'persona_form_view.dart';

class PersonaDetailView extends StatelessWidget {
  final Persona persona;
  const PersonaDetailView({super.key, required this.persona});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(persona.nombreCompleto),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () =>
                Get.to(() => PersonaFormView(persona: persona)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _campo('Identificación', persona.identificacion),
          _campo('Nombre', persona.nombre),
          _campo('Apellido', persona.apellido),
          _campo('Email', persona.email),
          _campo('Teléfono', persona.telefono ?? 'No registrado'),
          _campo('Dirección', persona.direccion ?? 'No registrada'),
        ],
      ),
    );
  }

  Widget _campo(String etiqueta, String valor) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(etiqueta,
              style: const TextStyle(
                  fontSize: 12, color: Colors.grey, fontWeight: FontWeight.bold)),
          const SizedBox(height: 2),
          Text(valor, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}
