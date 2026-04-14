import 'claseempleado.dart';

// Diccionario vacío (Map en Dart) para guardar los datos de los empleados
Map<int, Empleado> datosempleado = {};

// Variable para generar el id autonumérico
int _currentId = 1;

int getNextId() {
  return _currentId++;
}
