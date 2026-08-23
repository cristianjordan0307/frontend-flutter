import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/persona_controller.dart';
import 'views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'CRUD Personas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      // Se registra el controlador una sola vez, al arrancar la app,
      // para que esté disponible en todas las pantallas con Get.find().
      initialBinding: BindingsBuilder(() {
        Get.put(PersonaController());
      }),
      home: const HomeView(),
    );
  }
}
