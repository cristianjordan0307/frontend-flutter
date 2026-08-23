import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/persona_model.dart';

/// Excepción propia para poder mostrar mensajes de error entendibles en la UI
/// (por ejemplo, cuando el backend responde 409 por identificación o email duplicados).
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiService {
  // En emulador Android usar 10.0.2.2 en vez de 127.0.0.1.
  // Se puede sobreescribir en tiempo de build con:
  // flutter run --dart-define=API_BASE_URL=http://10.0.2.2:3000
  static const String _defaultBaseUrl = 'http://127.0.0.1:3000';
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: _defaultBaseUrl,
  );

  static const String _resource = '$baseUrl/api/personas';
  static const Map<String, String> _headers = {
    'Content-Type': 'application/json',
  };

  /// GET /api/personas
  Future<List<Persona>> getPersonas() async {
    final response = await http.get(Uri.parse(_resource), headers: _headers);

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Persona.fromJson(json)).toList();
    }
    throw ApiException(
      'No se pudo obtener la lista de personas.',
      statusCode: response.statusCode,
    );
  }

  /// GET /api/personas/{id}
  Future<Persona> getPersonaById(int id) async {
    final response =
        await http.get(Uri.parse('$_resource/$id'), headers: _headers);

    if (response.statusCode == 200) {
      return Persona.fromJson(jsonDecode(response.body));
    }
    if (response.statusCode == 404) {
      throw ApiException('La persona no existe.', statusCode: 404);
    }
    throw ApiException(
      'No se pudo obtener la persona.',
      statusCode: response.statusCode,
    );
  }

  /// POST /api/personas
  Future<Persona> createPersona(Persona persona) async {
    final response = await http.post(
      Uri.parse(_resource),
      headers: _headers,
      body: jsonEncode(persona.toJson()),
    );

    if (response.statusCode == 201 || response.statusCode == 200) {
      return Persona.fromJson(jsonDecode(response.body));
    }
    throw ApiException(
      _mensajeDeError(response),
      statusCode: response.statusCode,
    );
  }

  /// PUT /api/personas/{id}
  Future<Persona> updatePersona(Persona persona) async {
    if (persona.id == null) {
      throw ApiException('No se puede actualizar una persona sin id.');
    }
    final response = await http.put(
      Uri.parse('$_resource/${persona.id}'),
      headers: _headers,
      body: jsonEncode(persona.toJson()),
    );

    if (response.statusCode == 200) {
      return Persona.fromJson(jsonDecode(response.body));
    }
    throw ApiException(
      _mensajeDeError(response),
      statusCode: response.statusCode,
    );
  }

  /// DELETE /api/personas/{id}
  Future<void> deletePersona(int id) async {
    final response =
        await http.delete(Uri.parse('$_resource/$id'), headers: _headers);

    if (response.statusCode != 200 && response.statusCode != 204) {
      throw ApiException(
        'No se pudo eliminar la persona.',
        statusCode: response.statusCode,
      );
    }
  }

  /// Traduce la respuesta de error del backend (por ejemplo, 409 por
  /// identificación o email duplicados) a un mensaje legible.
  String _mensajeDeError(http.Response response) {
    try {
      final body = jsonDecode(response.body);
      if (body is Map && body['message'] != null) {
        return body['message'].toString();
      }
    } catch (_) {
      // Si el cuerpo no es JSON, seguimos con el mensaje genérico.
    }
    switch (response.statusCode) {
      case 409:
        return 'La identificación o el correo ya están registrados.';
      case 400:
        return 'Datos inválidos. Revisa los campos del formulario.';
      default:
        return 'Ocurrió un error inesperado (código ${response.statusCode}).';
    }
  }
}
