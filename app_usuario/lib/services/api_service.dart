import 'dart:convert';
import 'package:flutter/foundation.dart'; // Necesario para detectar si es Web
import 'package:http/http.dart' as http;

class ApiService {
  // Configuración PROFESIONAL: Detecta automáticamente dónde estás corriendo
  static String get baseUrl {
    if (kIsWeb) {
      return "http://localhost:3000/api/users"; // Para Chrome/Edge
    } else {
      return "http://10.0.2.2:3000/api/users"; // Para Emulador Android
    }
  }

  // Login
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );
      return _processResponse(response);
    } catch (e) {
      return {"success": false, "message": "No se pudo conectar al servidor"};
    }
  }

  // Registro
  static Future<Map<String, dynamic>> register(String name, int age, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/register'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({ "name": name, "age": age, "email": email, "password": password }),
      );
      return _processResponse(response);
    } catch (e) {
      return {"success": false, "message": "Error de conexión"};
    }
  }

  // Subir Foto
  static Future<Map<String, dynamic>> updatePhoto(String id, String base64Image) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/update-photo'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"id": id, "photoBase64": base64Image}),
      );
      return _processResponse(response);
    } catch (e) {
      return {"success": false, "message": "Error al subir imagen"};
    }
  }

  static Map<String, dynamic> _processResponse(http.Response response) {
    final body = jsonDecode(response.body);
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return {"success": true, "data": body};
    } else {
      return {"success": false, "message": body['msg'] ?? "Error desconocido"};
    }
  }
}