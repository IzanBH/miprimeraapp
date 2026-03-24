import 'package:mysql1/mysql1.dart';

abstract class DataBase {
  static final String _host = "localhost"; // 127.0.01
  static final int _port = 3306;
  static final String _user = "root";
  static final String _dbname = "miprimera_db";

  static Future<void> instalacion() async {
    var settings = ConnectionSettings(host: _host, port: _port, user: _user);
    MySqlConnection conn = await MySqlConnection.connect(settings);

    // es  una palabra reervada que detiene la ejecucuon hasa que se complete la metod que lleva detras//cuando pierdo
    await conn.query("CREATE DATABASE IF NOT EXISTS $_dbname");
    await conn.query("USE $_dbname");
    await crearTablaUsers(conn);
    await creartablpokemon(conn);
    await crearTablapokemon(conn);
    await conn.close();
  }

  static Future<MySqlConnection> obtenerConexion() async {
    var settings = ConnectionSettings(
      host: _host,
      port: _port,
      user: _user,
      db: _dbname,
    );
    MySqlConnection conn = await MySqlConnection.connect(settings);
    return conn;
  }

  static Future<void> crearTablaUsers(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS users  (
    iduser INT PRIMARY KEY AUTO_INCREMENT, 
    nombre VARCHAR(20) NOT NULL,
    nick VARCHAR(10) NOT NULL,
    password VARCHAR(10) NOT NULL)""");
  }

  static Future<void> crearTablapokemon(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS pokemon 
    (idpokemon INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(50)  NOT NULL,
    tipo1 VARCHAR (50)  NOT NULL,
    tipo2 VARCHAR (50),
    ataque INT NOT NULL,
    defensa INT NOT NULL,
    hp INT NOT NULL,
    velocidad  INT NOT NULL,
    ataqueespecial  INT NOT NULL,
    defensaespecial  INT NOT NULL) """);
  }

  static Future<void> creartablpokemon(MySqlConnection conn) async {
    await conn.query("""CREATE TABLE IF NOT EXISTS usuariopokemon
    (idusuarios INT PRIMARY KEY AUTO_INCREMENT,
    idusuario INT NOT NULL,
    idpokemon INT NOT NULL,
    apodo VARCHAR(50))""");
  }
}
