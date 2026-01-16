import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:reservar/api/apiService.dart' as apiService;
import 'package:reservar/service/reservarCorte.dart';
import 'package:reservar/usuario/cadastro.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _senhaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      backgroundColor: Colors.black,
      body: _configLogin(),
    );
  }

  Widget _configLogin() {
    return Center(
      child: Container(
        height: 450,
        width: 330,
        padding: EdgeInsetsDirectional.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.lightBlueAccent),
        ),
        child: Column(
          children: [
            SizedBox(height: 90),
            _formEmail(),
            SizedBox(height: 18),
            _formSenha(),
            SizedBox(height: 18),
            Row(
              children: [
                SizedBox(width: 20),
                _botaoLogin(),
                _botaoEsqueceuSenha(),
              ],
            ),
            SizedBox(height: 18),
            _botaoCadastro(),
          ],
        ),
      ),
    );
  }

  Widget _formEmail() {
    return TextFormField(
      controller: _emailController,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Email",
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.green),
        ),
        icon: Icon(Icons.email, color: Colors.white),
        labelStyle: TextStyle(color: Colors.white),
        border: UnderlineInputBorder(),
      ),
      textCapitalization: TextCapitalization.words,
    );
  }

  Widget _formSenha() {
    return TextFormField(
      controller: _senhaController,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        icon: Icon(Icons.lock, color: Colors.white),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.green),
        ),
        labelText: "Senha",
        labelStyle: TextStyle(color: Colors.white),
        border: UnderlineInputBorder(),
      ),
      textCapitalization: TextCapitalization.words,
      obscureText: true,
    );
  }

  Widget _botaoLogin() {
    return ElevatedButton(
      onPressed: () async {
        try {
          final response = await apiService.login(
            email: _emailController.text,
            senha: _senhaController.text,
          );

          final Map<String, dynamic> responseData = jsonDecode(response);
          final token = responseData['token'];

          final prefs = await SharedPreferences.getInstance();
          await prefs.setString('token', token);

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Login realizado com sucesso!')),
          );
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ReservarCorte()),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao entrar na conta: ${e.toString()}')),
          );
        }
      },
      style: ButtonStyle(
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 28)),
        backgroundColor: WidgetStatePropertyAll(Colors.blue),
      ),
      child: Text("Entrar", style: TextStyle(color: Colors.white)),
    );
  }

  Widget _botaoEsqueceuSenha() {
    return TextButton(onPressed: () {}, child: Text("Esquceu a senha?"));
  }

  Widget _botaoCadastro() {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Cadastro()),
        );
      },
      style: ButtonStyle(
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 28)),
        backgroundColor: WidgetStatePropertyAll(Colors.blue),
      ),
      child: Text("Cadastre-se", style: TextStyle(color: Colors.white)),
    );
  }
}
