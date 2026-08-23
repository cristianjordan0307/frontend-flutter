import 'package:get/get.dart';
import '../models/persona_model.dart';
import '../services/api_service.dart';

class PersonaController extends GetxController {
  final ApiService _apiService = ApiService();

  // Estado reactivo: la UI se reconstruye sola cuando estas variables cambian.
  final RxList<Persona> personas = <Persona>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool isSaving = false.obs;
  final RxnString errorMessage = RxnString();

  @override
  void onInit() {
    super.onInit();
    fetchPersonas();
  }

  Future<void> fetchPersonas() async {
    try {
      isLoading.value = true;
      errorMessage.value = null;
      final data = await _apiService.getPersonas();
      personas.assignAll(data);
    } on ApiException catch (e) {
      errorMessage.value = e.message;
    } catch (e) {
      errorMessage.value = 'No se pudo conectar con el servidor.';
    } finally {
      isLoading.value = false;
    }
  }

  /// Crea o actualiza según si la persona trae id.
  /// Devuelve true si la operación fue exitosa (para que la vista pueda cerrar el formulario).
  Future<bool> guardarPersona(Persona persona) async {
    try {
      isSaving.value = true;
      errorMessage.value = null;

      if (persona.id == null) {
        final creada = await _apiService.createPersona(persona);
        personas.add(creada);
      } else {
        final actualizada = await _apiService.updatePersona(persona);
        final index = personas.indexWhere((p) => p.id == actualizada.id);
        if (index != -1) personas[index] = actualizada;
      }
      return true;
    } on ApiException catch (e) {
      errorMessage.value = e.message;
      Get.snackbar('Error', e.message, snackPosition: SnackPosition.BOTTOM);
      return false;
    } catch (e) {
      errorMessage.value = 'No se pudo guardar la persona.';
      Get.snackbar('Error', errorMessage.value!,
          snackPosition: SnackPosition.BOTTOM);
      return false;
    } finally {
      isSaving.value = false;
    }
  }

  Future<void> eliminarPersona(int id) async {
    try {
      await _apiService.deletePersona(id);
      personas.removeWhere((p) => p.id == id);
      Get.snackbar('Listo', 'Persona eliminada',
          snackPosition: SnackPosition.BOTTOM);
    } on ApiException catch (e) {
      Get.snackbar('Error', e.message, snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar('Error', 'No se pudo eliminar la persona.',
          snackPosition: SnackPosition.BOTTOM);
    }
  }
}
