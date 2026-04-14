import 'dart:io';

void main() async {
  print('\n======================================================');
  print('🤖 Agente Repositorio: Sincronización Interactiva');
  print('======================================================\n');
  
  // 1. Verificar si git está instalado
  var gitCheck = await Process.run('git', ['--version']);
  if (gitCheck.exitCode != 0) {
    print('❌ Error: Git no está instalado o el comando "git" no se reconoce.');
    return;
  }

  // 2. Inicializar repositorio si no existe
  var gitStatus = await Process.run('git', ['status']);
  if (gitStatus.exitCode != 0) {
    print('📦 Repositorio local no encontrado. Inicializando "git init"...');
    await Process.run('git', ['init']);
  }

  // 3. Obtener el link del repositorio (Interactivo)
  stdout.write('🔗 Ingresa el link de tu repositorio en GitHub\n(Ej. https://github.com/tu-usuario/tu-repo.git)\n> ');
  String? repoLink = stdin.readLineSync()?.trim();

  if (repoLink == null || repoLink.isEmpty) {
    print('❌ Link vacío. Operación cancelada.');
    return;
  }

  // 4. Configurar el "remote" origin
  var remoteCheck = await Process.run('git', ['remote']);
  if (remoteCheck.stdout.toString().contains('origin')) {
    await Process.run('git', ['remote', 'set-url', 'origin', repoLink]);
    print('✅ Origen remoto actualizado.');
  } else {
    await Process.run('git', ['remote', 'add', 'origin', repoLink]);
    print('✅ Origen remoto (origin) configurado.');
  }

  // 5. Configurar la rama
  String rama = 'main';
  stdout.write('\n🌿 La rama por defecto es "main". ¿Deseas enviarlo a otra rama? (s/N) > ');
  String? cambiarRama = stdin.readLineSync()?.trim().toLowerCase();
  
  if (cambiarRama == 's' || cambiarRama == 'si' || cambiarRama == 'y') {
    stdout.write('👉 Ingresa el nombre de la nueva rama > ');
    String? ramaIngresada = stdin.readLineSync()?.trim();
    if (ramaIngresada != null && ramaIngresada.isNotEmpty) {
      rama = ramaIngresada;
    }
  }

  // 6. Preparar archivos (add)
  print('\n📂 Añadiendo archivos al commit (git add .)...');
  await Process.run('git', ['add', '.']);

  // 7. Preguntar el mensaje del commit
  stdout.write('\n📝 Ingresa el mensaje para este commit > ');
  String? commitMensaje = stdin.readLineSync()?.trim();
  
  if (commitMensaje == null || commitMensaje.isEmpty) {
    commitMensaje = 'Commit inicial/actualización (Generado por Agente)';
    print('ℹ️ Usando mensaje por defecto: "$commitMensaje"');
  }

  var commitObj = await Process.run('git', ['commit', '-m', commitMensaje]);
  if (commitObj.stdout.toString().contains('nothing to commit')) {
    print('⚠️ No hay cambios nuevos detectados para hacer commit.');
  } else {
    print('✅ Commit guardado con éxito.');
  }

  // IMPORTANTE: Se renombra la rama DESPUÉS del primer commit 
  // (Git no permite renombrar ramas si el repositorio no tiene commits previos)
  await Process.run('git', ['branch', '-M', rama]);
  print('✅ Rama activa unificada/configurada a "$rama".');

  // 8. Push a GitHub
  print('\n🚀 Subiendo el proyecto a GitHub en la rama "$rama"...\n');
  
  // Usar inheritStdio permite que si git necesita pedir credenciales, pueda interactuar con la consola
  var pushProcess = await Process.start(
    'git', 
    ['push', '-u', 'origin', rama],
    mode: ProcessStartMode.inheritStdio,
  );
  
  int pushExitCode = await pushProcess.exitCode;
  
  if (pushExitCode == 0) {
    print('\n🎉 ¡Agente terminó con éxito! Tu proyecto está ahora en GitHub.\n');
  } else {
    print('\n❌ Ocurrió un error al subir los archivos. Revisa si tienes permisos en el repositorio (Código $pushExitCode).\n');
  }
}
