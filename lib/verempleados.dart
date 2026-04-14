import 'package:flutter/material.dart';
import 'diccionarioempleado.dart';

class VerEmpleadosScreen extends StatelessWidget {
  const VerEmpleadosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final listaEmpleados = datosempleado.values.toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Directorio', style: TextStyle(fontWeight: FontWeight.w400, color: Color(0xFF37474F))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF7986CB)),
        centerTitle: true,
      ),
      body: listaEmpleados.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8EAF6),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.folder_open_outlined, size: 60, color: Color(0xFF9FA8DA)),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Tu directorio está vacío',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w400, color: Color(0xFF546E7A)),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Agrega empleados para verlos aquí.',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w300, color: Color(0xFF90A4AE)),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              itemCount: listaEmpleados.length,
              itemBuilder: (context, index) {
                final empleado = listaEmpleados[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 15,
                        spreadRadius: 2,
                        offset: const Offset(0, 4)
                      )
                    ]
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
                    leading: Container(
                      width: 54,
                      height: 54,
                      decoration: const BoxDecoration(
                        color: Color(0xFFE8EAF6), // Fondo morado muy claro
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          empleado.nombre.isNotEmpty ? empleado.nombre[0].toUpperCase() : '#',
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF7986CB),
                            fontSize: 22,
                          ),
                        ),
                      ),
                    ),
                    title: Text(
                      empleado.nombre,
                      style: const TextStyle(
                        fontSize: 17, 
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF37474F)
                      ),
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.business_center_outlined, size: 14, color: Color(0xFF90A4AE)),
                              const SizedBox(width: 8),
                              Text(empleado.puesto, style: const TextStyle(fontSize: 14, color: Color(0xFF607D8B), fontWeight: FontWeight.w300)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              const Icon(Icons.payments_outlined, size: 14, color: Color(0xFF90A4AE)),
                              const SizedBox(width: 8),
                              Text(
                                '\$${empleado.salario.toStringAsFixed(2)}', 
                                style: const TextStyle(
                                  fontSize: 14, 
                                  fontWeight: FontWeight.w400, 
                                  color: Color(0xFF7986CB)
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    trailing: Text(
                      'ID: ${empleado.id}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFFCFD8DC),
                        fontWeight: FontWeight.w500
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
