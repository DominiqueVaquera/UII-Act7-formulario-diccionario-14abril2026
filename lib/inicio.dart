import 'package:flutter/material.dart';

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      body: SafeArea(
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFE8EAF6), Color(0xFFF5F7FA)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            )
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 25,
                        spreadRadius: 8,
                      )
                    ]
                  ),
                  child: const Icon(Icons.groups_outlined, size: 80, color: Color(0xFF7986CB)),
                ),
                const SizedBox(height: 35),
                const Text(
                  'Gestión de Personal',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF37474F), // Gris profundo pero suave
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Un espacio tranquilo para organizar tu equipo',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFF78909C),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 55),
                _buildSoftButton(
                  context: context,
                  label: 'Agregar Empleado',
                  icon: Icons.person_add_alt_1_outlined,
                  route: '/captura',
                  isPrimary: true,
                ),
                const SizedBox(height: 20),
                _buildSoftButton(
                  context: context,
                  label: 'Ver Directorio',
                  icon: Icons.view_list_rounded,
                  route: '/ver',
                  isPrimary: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSoftButton({
    required BuildContext context,
    required String label,
    required IconData icon,
    required String route,
    required bool isPrimary,
  }) {
    return ElevatedButton.icon(
      onPressed: () {
        Navigator.pushNamed(context, route);
      },
      icon: Icon(icon, color: isPrimary ? Colors.white : const Color(0xFF7986CB)),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isPrimary ? const Color(0xFF7986CB) : Colors.white,
        foregroundColor: isPrimary ? Colors.white : const Color(0xFF7986CB),
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 18),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, letterSpacing: 0.5),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: isPrimary ? 3 : 0,
        shadowColor: isPrimary ? const Color(0xFF7986CB).withOpacity(0.4) : Colors.transparent,
        minimumSize: const Size(280, 56),
      ),
    );
  }
}
