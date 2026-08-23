import 'package:flutter/material.dart';
import '../models/persona_model.dart';

class PersonaCard extends StatelessWidget {
  final Persona persona;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const PersonaCard({
    super.key,
    required this.persona,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          child: Text(persona.nombre.isNotEmpty
              ? persona.nombre[0].toUpperCase()
              : '?'),
        ),
        title: Text(persona.nombreCompleto),
        subtitle: Text('${persona.identificacion} · ${persona.email}'),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
