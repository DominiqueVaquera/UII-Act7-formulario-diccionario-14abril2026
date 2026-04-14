import 'claseempleado.dart';
import 'diccionarioempleado.dart';

class GuardarDatosDiccionario {
  // Agente encargado de modificar el diccionarioempleado
  static void guardarEmpleado(Empleado empleado) {
    datosempleado[empleado.id] = empleado;
  }
}
