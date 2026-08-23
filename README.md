# 🦋 CRUD Personas — Flutter Frontend

Frontend de una aplicación CRUD desarrollado con **Flutter + GetX**, que consume una **API REST** local para gestionar un catálogo de personas.

## 🚀 Stack

| Tecnología | Versión | Uso |
|---|---|---|
| Flutter | ≥ 3.0.0 | Framework principal |
| Dart | ≥ 3.0.0 | Lenguaje |
| GetX | ^4.6.6 | Estado reactivo + navegación |
| HTTP | ^1.2.1 | Peticiones a la API REST |

## ▶️ Cómo ejecutar

### Requisitos previos
- Flutter SDK ≥ 3.0.0 instalado
- API REST corriendo en `http://127.0.0.1:3000` (ver backend)
- Chrome instalado (para modo web)

### Instalación

```bash
# 1. Instalar dependencias
flutter pub get

# 2a. Ejecutar en Chrome (recomendado)
flutter run -d chrome --web-port=8080

# 2b. Ejecutar como app de escritorio Windows
flutter run -d windows
```

### Cambiar la URL de la API

Por defecto apunta a `http://127.0.0.1:3000`. Para cambiarla en tiempo de ejecución:

```bash
flutter run --dart-define=API_BASE_URL=http://TU_IP:3000
```

> ⚠️ En emulador Android usar `http://10.0.2.2:3000` en lugar de `127.0.0.1`.

## 📁 Estructura del proyecto

```
lib/
├── main.dart                    # Punto de entrada
├── models/
│   └── persona_model.dart       # Entidad Persona
├── controllers/
│   └── persona_controller.dart  # Lógica de negocio (GetX)
├── services/
│   └── api_service.dart         # Cliente HTTP REST
├── views/
│   ├── home_view.dart
│   ├── persona_list_view.dart
│   ├── persona_form_view.dart
│   └── persona_detail_view.dart
├── widgets/
│   └── persona_card.dart
└── validations/
    └── persona_validations.dart
```

## 🔌 Endpoints consumidos

| Método | Endpoint | Descripción |
|---|---|---|
| GET | `/api/personas` | Listar todas las personas |
| GET | `/api/personas/{id}` | Obtener una persona |
| POST | `/api/personas` | Crear persona |
| PUT | `/api/personas/{id}` | Actualizar persona |
| DELETE | `/api/personas/{id}` | Eliminar persona |

## 🛡️ Variables de entorno

Este proyecto **no requiere archivos `.env`**. La URL de la API se configura mediante `--dart-define` en tiempo de compilación (ver sección anterior).

---

Desarrollado con ❤️ usando Flutter
