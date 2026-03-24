import 'utils/utils.dart';

main() async {
  await DataBase.instalacion();
  String menu = Navegacion.inicio;
  while (true) {
    switch (menu) {
      case "principal":
        menu = Navegacion.principal();
        break;
      case "registro":
        menu =
            await Navegacion.registro(); // await porque registro es asincrono
        break;
      case "login":
        menu = await Navegacion.login();

      case "home":
        print("bienvenido");
        menu = Navegacion.home();
        break;

      case "buscar":
        print("esta opcion no es valida");
        return "home";
    }
    if (menu == "salir") {
      print("has elegido salir");
      break;
    }
  }
}
