class PersonaValidations {
  // identificacion VARCHAR(50) NOT NULL
  static String? identificacion(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'La identificación es obligatoria';
    }
    if (value.length > 50) {
      return 'Máximo 50 caracteres';
    }
    return null;
  }

  // nombre VARCHAR(100) NOT NULL
  static String? nombre(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El nombre es obligatorio';
    }
    if (value.length > 100) {
      return 'Máximo 100 caracteres';
    }
    return null;
  }

  // apellido VARCHAR(100) NOT NULL
  static String? apellido(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El apellido es obligatorio';
    }
    if (value.length > 100) {
      return 'Máximo 100 caracteres';
    }
    return null;
  }

  // email VARCHAR(100) NOT NULL, formato válido
  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'El email es obligatorio';
    }
    if (value.length > 100) {
      return 'Máximo 100 caracteres';
    }
    final regex = RegExp(r'^[\w\.\-]+@[\w\-]+\.[a-zA-Z]{2,}$');
    if (!regex.hasMatch(value)) {
      return 'Formato de email inválido';
    }
    return null;
  }

  // telefono VARCHAR(20), opcional
  static String? telefono(String? value) {
    if (value == null || value.trim().isEmpty) return null; // opcional
    if (value.length > 20) {
      return 'Máximo 20 caracteres';
    }
    return null;
  }

  // direccion VARCHAR(255), opcional
  static String? direccion(String? value) {
    if (value == null || value.trim().isEmpty) return null; // opcional
    if (value.length > 255) {
      return 'Máximo 255 caracteres';
    }
    return null;
  }
}
