import 'package:flutter/material.dart';
import 'inicio.dart';
import 'capturaempleados.dart';
import 'verempleados.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión de Empleados',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9FA8DA), // Tono pastel violeta-azulado
          primary: const Color(0xFF7986CB),
          secondary: const Color(0xFFC5CAE9),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA), // Gris azulado súper claro y suave
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const InicioScreen(),
        '/captura': (context) => const CapturaEmpleadosScreen(),
        '/ver': (context) => const VerEmpleadosScreen(),
      },
    );
  }
}
