import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/persona_controller.dart';
import '../models/persona_model.dart';
import '../validations/persona_validations.dart';

class PersonaFormView extends StatefulWidget {
  final Persona? persona; // null = creando, no null = editando

  const PersonaFormView({super.key, this.persona});

  @override
  State<PersonaFormView> createState() => _PersonaFormViewState();
}

class _PersonaFormViewState extends State<PersonaFormView> {
  final _formKey = GlobalKey<FormState>();
  final controller = Get.find<PersonaController>();

  late final TextEditingController _identificacion;
  late final TextEditingController _nombre;
  late final TextEditingController _apellido;
  late final TextEditingController _email;
  late final TextEditingController _telefono;
  late final TextEditingController _direccion;

  bool get esEdicion => widget.persona != null;

  @override
  void initState() {
    super.initState();
    final p = widget.persona;
    _identificacion = TextEditingController(text: p?.identificacion ?? '');
    _nombre = TextEditingController(text: p?.nombre ?? '');
    _apellido = TextEditingController(text: p?.apellido ?? '');
    _email = TextEditingController(text: p?.email ?? '');
    _telefono = TextEditingController(text: p?.telefono ?? '');
    _direccion = TextEditingController(text: p?.direccion ?? '');
  }

  @override
  void dispose() {
    _identificacion.dispose();
    _nombre.dispose();
    _apellido.dispose();
    _email.dispose();
    _telefono.dispose();
    _direccion.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;

    final persona = Persona(
      id: widget.persona?.id, // null al crear, presente al editar
      identificacion: _identificacion.text.trim(),
      nombre: _nombre.text.trim(),
      apellido: _apellido.text.trim(),
      email: _email.text.trim(),
      telefono: _telefono.text.trim().isEmpty ? null : _telefono.text.trim(),
      direccion: _direccion.text.trim().isEmpty ? null : _direccion.text.trim(),
    );

    final exito = await controller.guardarPersona(persona);
    if (exito && mounted) {
      Get.back(); // vuelve al listado o al detalle
      Get.snackbar(
        'Listo',
        esEdicion ? 'Persona actualizada' : 'Persona creada',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    // Si no fue exitoso, el controlador ya mostró el snackbar de error
    // (por ejemplo, identificación o email duplicados) y el usuario
    // puede corregir el campo sin perder lo que ya escribió.
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(esEdicion ? 'Editar persona' : 'Nueva persona'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _identificacion,
              decoration: const InputDecoration(labelText: 'Identificación'),
              validator: PersonaValidations.identificacion,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nombre,
              decoration: const InputDecoration(labelText: 'Nombre'),
              validator: PersonaValidations.nombre,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _apellido,
              decoration: const InputDecoration(labelText: 'Apellido'),
              validator: PersonaValidations.apellido,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
              validator: PersonaValidations.email,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telefono,
              decoration:
                  const InputDecoration(labelText: 'Teléfono (opcional)'),
              keyboardType: TextInputType.phone,
              validator: PersonaValidations.telefono,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _direccion,
              decoration:
                  const InputDecoration(labelText: 'Dirección (opcional)'),
              validator: PersonaValidations.direccion,
            ),
            const SizedBox(height: 24),
            Obx(() => ElevatedButton(
                  onPressed: controller.isSaving.value ? null : _guardar,
                  child: controller.isSaving.value
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(esEdicion ? 'Guardar cambios' : 'Crear persona'),
                )),
          ],
        ),
      ),
    );
  }
}
