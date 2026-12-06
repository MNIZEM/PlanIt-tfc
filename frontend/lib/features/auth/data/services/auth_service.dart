import 'package:dio/dio.dart';
import 'package:planit_app/core/network/dio_client.dart';

class AuthService {
  final DioClient _dioClient = DioClient();
  //Login
  Future<String?> login(String username, String password) async {
    try {
      final response = await _dioClient.dio.post(
        '/auth/login',
        data: {
          'username': username,
          'password': password,
        },
        options: Options(responseType: ResponseType.plain),
      );

      if (response.statusCode == 200 && response.data != null) {
        final rawData = response.data.toString();
        // El backend responde en texto plano con prefijo "Token JWT: "
        final token = rawData.startsWith('Token JWT: ')
            ? rawData.replaceFirst('Token JWT: ', '').trim()
            : rawData.trim();

        return token.isNotEmpty ? token : null;
      }
      return null;
    } on DioException catch (e) {
      throw Exception(
        'Error en el inicio de sesión: ${e.response?.data ?? e.message ?? 'sin detalle'}',
      );
    }
  }

  //Registro
  Future<String> register({
    required String username,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dioClient.dio.post(
        '/auth/register',
        data: {
          'username': username.trim(),
          'email': email.trim(),
          'password': password,
        },
        options: Options(responseType: ResponseType.plain),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data?.toString().trim().isNotEmpty == true
            ? response.data.toString().trim()
            : 'Usuario registrado exitosamente.';
      }

      throw Exception('Error inesperado al registrar el usuario.');
    } on DioException catch (e) {
      final serverMessage = e.response?.data?.toString();
      throw Exception(
        serverMessage != null && serverMessage.isNotEmpty
            ? serverMessage
            : 'Error de conexión al registrar: ${e.message ?? 'sin detalle'}',
      );
    }
  }
}