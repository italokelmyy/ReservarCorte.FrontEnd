import 'package:flutter/material.dart';
import 'package:reservar/api/apiService.dart' as apiService;
import 'package:reservar/usuario/login.dart';

class Cadastro extends StatefulWidget {
  const Cadastro({super.key});

  @override
  State<Cadastro> createState() => _CadastroState();
}

class _CadastroState extends State<Cadastro> {
  final TextEditingController _nomeController = TextEditingController();

  final TextEditingController _sobrenomeController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _senhaController = TextEditingController();
  final TextEditingController _confirmarSenhaController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue),
      backgroundColor: Colors.black,
      body: _configCadastro(),
    );
  }

  Widget _configCadastro() {
    return Center(
      child: Container(
        height: 500,
        width: 330,
        padding: EdgeInsetsDirectional.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.lightBlueAccent),
        ),
        child: Column(
          children: [
            SizedBox(height: 20),
            _formNome(),
            SizedBox(height: 18),
            _formSobrenome(),
            SizedBox(height: 18),
            _formEmail(),
            SizedBox(height: 18),
            _formSenha(),
            SizedBox(height: 18),
            _formSenhaConfirm(),
            SizedBox(height: 50),
            _botaoCadastrase(),
          ],
        ),
      ),
    );
  }

  Widget _formNome() {
    return TextFormField(
      controller: _nomeController,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: "Nome",
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.green),
        ),
        icon: Icon(Icons.account_circle_rounded, color: Colors.white),
        labelStyle: TextStyle(color: Colors.white),
        border: UnderlineInputBorder(),
      ),
      textCapitalization: TextCapitalization.words,
    );
  }

  Widget _formSobrenome() {
    return TextFormField(
      controller: _sobrenomeController,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.green),
        ),
        labelText: "Sobrenome",
        icon: Icon(Icons.account_circle, color: Colors.white),
        labelStyle: TextStyle(color: Colors.white),
        border: UnderlineInputBorder(),
      ),
      textCapitalization: TextCapitalization.words,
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
      obscureText: true,
    );
  }

  Widget _formSenhaConfirm() {
    return TextFormField(
      controller: _confirmarSenhaController,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        icon: Icon(Icons.lock, color: Colors.white),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.green),
        ),
        labelText: "Confirmar Senha",
        labelStyle: TextStyle(color: Colors.white),
        border: UnderlineInputBorder(),
      ),
      obscureText: true,
    );
  }

  Widget _botaoCadastrase() {
    return ElevatedButton(
      onPressed: () async {
        try {
          final response = await apiService.cadastrar(
            nome: _nomeController.text,
            sobrenome: _sobrenomeController.text,
            email: _emailController.text,
            senha: _senhaController.text,
            confirmarSenha: _confirmarSenhaController.text,
          );

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Cadastro realizado com sucesso! $response'),
            ),
          );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const Login()),
          );
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erro ao cadastrar: ${e.toString()}')),
          );
        }
      },
      style: ButtonStyle(
        padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 28)),
        backgroundColor: WidgetStatePropertyAll(Colors.blue),
      ),
      child: Text("Cadastre-se", style: TextStyle(color: Colors.white)),
    );
  }
}
