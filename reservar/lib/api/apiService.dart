import 'dart:convert';
import 'package:http/http.dart' as http;

final String _baseUrl = "http://192.168.100.2:8080";

Future<String> login({required String senha, required String email}) async {
  final String apiUrl = '$_baseUrl/usuario/login';

  final body = {"email": email, "senha": senha};

  try {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(body),
    );

    final responseBody = utf8.decode(response.bodyBytes);

    if (response.statusCode == 200) {
      return responseBody;
    } else {
      throw Exception(
        responseBody.isNotEmpty ? responseBody : 'Usuário ou senha inválidos.',
      );
    }
  } catch (e) {
    throw Exception('Erro de conexão: ${e.toString()}');
  }
}

Future<String> cadastrar({
  required String nome,
  required String sobrenome,
  required String email,
  required String senha,
  required String confirmarSenha,
}) async {
  final String apiUrl = '$_baseUrl/usuario/cadastro';

  final body = {
    'nome': nome,
    'sobrenome': sobrenome,
    'email': email,
    'senha': senha,
    'confirmarSenha': confirmarSenha,
  };

  try {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(body),
    );

    final responseBody = utf8.decode(response.bodyBytes);

    if (response.statusCode == 200 || response.statusCode == 409) {
      return responseBody;
    } else {
      throw Exception('Falha ao cadastrar. Código: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Erro de conexão: ${e.toString()}');
  }
}

Future<String> reservarCorte({
  required String data,
  required String hora,
  required String token,
}) async {
  final String apiUrl = '$_baseUrl/reserva/reservarCorte';

  final body = {"data": data, "hora": hora};

  try {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {
        'Content-Type': 'application/json; charset=UTF-8',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(body),
    );

    final responseBody = utf8.decode(response.bodyBytes);

    if (response.statusCode == 200) {
      return responseBody;
    } else {
      throw Exception(responseBody);
    }
  } catch (e) {
    throw Exception('Erro de conexão: $e');
  }
}
