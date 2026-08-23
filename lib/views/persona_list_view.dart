import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/persona_controller.dart';
import '../widgets/persona_card.dart';
import 'persona_detail_view.dart';
import 'persona_form_view.dart';

class PersonaListView extends StatelessWidget {
  const PersonaListView({super.key});

  @override
  Widget build(BuildContext context) {
    // El controlador ya fue registrado en main.dart (initialBinding),
    // así que aquí solo lo recuperamos con Get.find().
    final controller = Get.find<PersonaController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Personas')),
      body: RefreshIndicator(
        onRefresh: controller.fetchPersonas,
        child: Obx(() {
          if (controller.isLoading.value && controller.personas.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (controller.errorMessage.value != null &&
              controller.personas.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(controller.errorMessage.value!,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: controller.fetchPersonas,
                      child: const Text('Reintentar'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (controller.personas.isEmpty) {
            return const Center(child: Text('No hay personas registradas'));
          }

          return ListView.builder(
            itemCount: controller.personas.length,
            itemBuilder: (context, index) {
              final persona = controller.personas[index];
              return PersonaCard(
                persona: persona,
                onTap: () => Get.to(() => PersonaDetailView(persona: persona)),
                onDelete: () => _confirmarEliminar(context, controller, persona.id!),
              );
            },
          );
        }),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Get.to(() => const PersonaFormView()),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _confirmarEliminar(
      BuildContext context, PersonaController controller, int id) {
    Get.defaultDialog(
      title: 'Eliminar persona',
      middleText: '¿Seguro que deseas eliminarla? Esta acción no se puede deshacer.',
      textConfirm: 'Eliminar',
      textCancel: 'Cancelar',
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back(); // cierra el diálogo
        controller.eliminarPersona(id);
      },
    );
  }
}
