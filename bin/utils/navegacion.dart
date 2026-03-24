import 'dart:io';
import '../entities/entities.dart';
import 'utils.dart';

abstract class Navegacion {
  // las prorpiedades y metodos estaticos no pertenecen a los objetos
  static String inicio = "principal";
  static String principal() {
    String opcion;
    do {
      
      stdout.writeln("""introduce opcion:
   1. introduce 
   2. iniciar sesion 
   3. Salir """);
      opcion = stdin.readLineSync() ?? "Error";
      if (_opcionInvalida(opcion, 3)) {
        stdout.writeln("Opcion no valida");
      }
    } while (_opcionInvalida(opcion, 3));
    if (opcion == "1") {
      return "login";
    } else if (opcion == "2") {
      return "registro";
    } else {
      return "salir";
    }
  }

  static Future<String> registro() async {
    String nombre;
    String password;
    String nick;

    Map<String, String> datos = {};
    do {
      stdout.writeln("""Registro:
 Introduce tu nombre """);
      nombre = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu usuario");
      nick = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu contraseña");
      password = stdin.readLineSync() ?? "Errror";
      if (nombre.isEmpty || nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningun campo puede estar vacio");
      }
      if (password.length < 6) {
        stdout.writeln("La contraseña no puede tener menos de 6 caracteres");
      }
    } while (nombre.isEmpty ||
        nick.isEmpty ||
        password.isEmpty ||
        password.length < 6);
    datos = {"nombre": nombre, "nick": nick, "password": password};
    bool registrado = await Usuario.registro(datos);
    if (registrado) {
      print("Has elegido correctamente");
      return "principal";
    } else {
      print("El usuario ya existe, vulve a intentar");
      return "registro";
    }
  }

  static Future<String> login() async {
    String nick;
    String password;

    do {
      stdout.writeln("Introduce tu usuario");
      nick = stdin.readLineSync() ?? "Error";
      stdout.writeln("Introduce tu contraseña");
      password = stdin.readLineSync() ?? "Errror";
      if (nick.isEmpty || password.isEmpty) {
        stdout.writeln("Ningun campo puede estar vacio");
      }
    } while (nick.isEmpty || password.isEmpty || password.length < 6);
    bool logeado = await Sesion.login(nick, password);
    if (logeado) {
      print("Bienvenido ${Sesion.usuario!.nombre}");
      return "home";
    } else {
      print("Tu nick o contraseña");
      return "principal";
    }
  }

  static String home() {
    String opcion;
    do {
      stdout.writeln("""introduce opcion:
   1.Buscado
   2.Quiz 
   3.Compr aleatoria
   4.Mi equipo
   5. Salir""");
      opcion = stdin.readLineSync() ?? "Error";
      if (_opcionInvalida(opcion, 5)) {
        stdout.writeln("Opcion no valida");
      }
    } while (_opcionInvalida(opcion, 5));
    switch (opcion) {
      case "1":
        return "buscar";
      case "2":
        print("Esta opcionn no esta disponible");
        return "home";
      case "3":
        print("Esta opcionn no esta disponible");
        return "home";
      case "4":
        print("Esta opcionn no esta disponible");
        return "home";
      default:
        return "principal";
    }
  }

  static bool _opcionInvalida(String opcion, int numero) {
    return (int.tryParse(opcion) ?? 0) > numero ||
        (int.tryParse(opcion) ?? 0) < 1;
  }
}
