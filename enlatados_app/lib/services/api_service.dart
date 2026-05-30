import 'dart:io';
import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {

  static const String baseUrl = "http://192.168.1.28:8080";


  static Future<dynamic> loginUsuario(int id, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/usuarios/login'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "id": id,
        "password": password,
      }),
    );

    if (response.statusCode == 200) {
      if (response.body.isEmpty || response.body == "null") {
        return null;
      }
      return jsonDecode(response.body);
    } else {
      return null;
    }
  }


  static Future<List<dynamic>> getUsuarios() async {
    final response = await http.get(Uri.parse('$baseUrl/usuarios'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al cargar usuarios");
    }
  }

  static Future<void> crearUsuario(
      int id,
      String nombre,
      String apellido,
      String password,
      ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/usuarios'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "id": id,
        "nombre": nombre,
        "apellido": apellido,
        "password": password,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al crear usuario");
    }
  }


  static Future<List<dynamic>> getClientes() async {
    final response = await http.get(Uri.parse('$baseUrl/clientes'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al cargar clientes");
    }
  }

  static Future<void> crearCliente(
      int cui,
      String nombre,
      String apellido,
      String telefono,
      String direccion,
      ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/clientes'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "cui": cui,
        "nombre": nombre,
        "apellido": apellido,
        "telefono": telefono,
        "direccion": direccion,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al crear cliente");
    }
  }

  static Future<void> eliminarCliente(int cui) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/clientes/$cui'),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al eliminar cliente");
    }
  }


  static Future<List<dynamic>> getPedidos() async {
    final response = await http.get(Uri.parse('$baseUrl/pedidos'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al cargar pedidos");
    }
  }

  static Future<void> crearPedido(
      int cui,
      String origen,
      String destino,
      int cajas,
      ) async {
    final response = await http.post(
      Uri.parse(
        '$baseUrl/pedidos?cui=$cui&origen=$origen&destino=$destino&cajas=$cajas',
      ),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al crear pedido");
    }
  }

  static Future<void> completarPedido(int id) async {
    final response = await http.post(
      Uri.parse('$baseUrl/pedidos/completar/$id'),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al completar pedido");
    }
  }

  // ================= REPORTES =================
  static Future<String> getReportePedidos() async {
    final response = await http.get(
      Uri.parse('$baseUrl/pedidos/reporte'),
    );

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception("Error al cargar reporte");
    }
  }


  static Future<List<dynamic>> getRepartidores() async {
    final response = await http.get(Uri.parse('$baseUrl/repartidores'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al cargar repartidores");
    }
  }

  static Future<void> crearRepartidor(
      int cui,
      String nombre,
      String apellido,
      String licencia,
      String telefono,
      ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/repartidores'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "cui": cui,
        "nombre": nombre,
        "apellido": apellido,
        "licencia": licencia,
        "telefono": telefono,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al crear repartidor");
    }
  }

  static Future<void> eliminarRepartidor(int cui) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/repartidores/$cui'),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al eliminar repartidor");
    }
  }


  static Future<List<dynamic>> getVehiculos() async {
    final response = await http.get(Uri.parse('$baseUrl/vehiculos'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al cargar vehículos");
    }
  }

  static Future<void> crearVehiculo(
      String placa,
      String marca,
      String modelo,
      String color,
      int anio,
      ) async {
    final response = await http.post(
      Uri.parse('$baseUrl/vehiculos'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "placa": placa,
        "marca": marca,
        "modelo": modelo,
        "color": color,
        "anio": anio,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al crear vehículo");
    }
  }

  static Future<void> eliminarVehiculo(String placa) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/vehiculos/$placa'),
    );

    if (response.statusCode != 200) {
      throw Exception("Error al eliminar vehículo");
    }
  }


  static Future<String> cargarCsv(String tipo, File archivo) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/carga/$tipo'),
    );

    request.files.add(
      await http.MultipartFile.fromPath('file', archivo.path),
    );

    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception("Error al cargar CSV: ${response.body}");
    }
  }
  static Future<String> cargarCsvWeb(
      String tipo,
      Uint8List bytes,
      String fileName,
      ) async {

    var request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/carga/$tipo'),
    );

    request.files.add(
      http.MultipartFile.fromBytes(
        'file',
        bytes,
        filename: fileName,
      ),
    );

    var response = await request.send();

    return await response.stream.bytesToString();
  }

  static Future<String> cargarAlmacen(int cantidad) async {
    final response = await http.post(
      Uri.parse('$baseUrl/carga/almacen?cantidad=$cantidad'),
    );

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception("Error al cargar almacén");
    }
  }


  static Future<List<dynamic>> getAlmacen() async {
    final response = await http.get(Uri.parse('$baseUrl/almacen'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al cargar almacén");
    }
  }

  static Future<int> getTotalAlmacen() async {
    final response = await http.get(Uri.parse('$baseUrl/almacen/total'));

    if (response.statusCode == 200) {
      return int.parse(response.body);
    } else {
      throw Exception("Error al cargar total de almacén");
    }
  }

  static Future<String> agregarCajasAlmacen(int cantidad) async {
    final response = await http.post(
      Uri.parse('$baseUrl/almacen/agregar?cantidad=$cantidad'),
    );

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception("Error al agregar cajas al almacén");
    }
  }
  static Future<String> crearPedidoConRespuesta(
      int cui,
      String origen,
      String destino,
      int cajas,
      ) async {
    final response = await http.post(
      Uri.parse(
        '$baseUrl/pedidos?cui=$cui&origen=$origen&destino=$destino&cajas=$cajas',
      ),
    );

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception("Error al crear pedido");
    }
  }
  static String getReporteImagenUrl(String tipo) {
    switch (tipo) {
      case "usuarios":
        return '$baseUrl/usuarios/reporte/imagen';
      case "clientes":
        return '$baseUrl/clientes/reporte/imagen';
      case "repartidores":
        return '$baseUrl/repartidores/reporte/imagen';
      case "vehiculos":
        return '$baseUrl/vehiculos/reporte/imagen';
      case "pedidos":
        return '$baseUrl/pedidos/reporte/imagen';
      case "almacen":
        return '$baseUrl/almacen/reporte/imagen';
      default:
        return '$baseUrl/pedidos/reporte/imagen';
    }
  }
}