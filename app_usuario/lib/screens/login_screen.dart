import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'register_screen.dart'; // Si marca error aquí es porque falta el Archivo B
import 'profile_screen.dart'; // Si marca error aquí es porque falta el Archivo C

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);
    final res = await ApiService.login(_emailController.text, _passController.text);
    setState(() => _isLoading = false);

    if (res['success']) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ProfileScreen(user: res['data']['user'])),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'])));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Iniciar Sesión")),
      body: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: 400), // Para que se vea bien en Chrome
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(controller: _emailController, decoration: InputDecoration(labelText: "Correo", prefixIcon: Icon(Icons.email))),
              SizedBox(height: 10),
              TextField(controller: _passController, decoration: InputDecoration(labelText: "Contraseña", prefixIcon: Icon(Icons.lock)), obscureText: true),
              SizedBox(height: 20),
              _isLoading 
                ? CircularProgressIndicator() 
                : ElevatedButton(onPressed: _login, child: Text("INGRESAR")),
              TextButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RegisterScreen())),
                child: Text("¿No tienes cuenta? Regístrate aquí"),
              )
            ],
          ),
        ),
      ),
    );
  }
}