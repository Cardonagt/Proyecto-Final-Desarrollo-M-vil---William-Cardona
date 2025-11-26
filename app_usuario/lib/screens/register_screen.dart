import 'package:flutter/material.dart';
import '../services/api_service.dart';

class RegisterScreen extends StatefulWidget {
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _emailController = TextEditingController();
  final _passController = TextEditingController();
  bool _isLoading = false;

  void _register() async {
    if (_nameController.text.isEmpty || _ageController.text.isEmpty) return;
    
    setState(() => _isLoading = true);
    final res = await ApiService.register(
      _nameController.text,
      int.parse(_ageController.text),
      _emailController.text,
      _passController.text,
    );
    setState(() => _isLoading = false);

    if (res['success']) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Registro exitoso")));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(res['message'])));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registro")),
      body: Center(
        child: Container(
          constraints: BoxConstraints(maxWidth: 400),
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(controller: _nameController, decoration: InputDecoration(labelText: "Nombre")),
              TextField(controller: _ageController, decoration: InputDecoration(labelText: "Edad")),
              TextField(controller: _emailController, decoration: InputDecoration(labelText: "Correo")),
              TextField(controller: _passController, decoration: InputDecoration(labelText: "Contraseña"), obscureText: true),
              SizedBox(height: 20),
              ElevatedButton(onPressed: _register, child: Text("REGISTRARSE")),
            ],
          ),
        ),
      ),
    );
  }
}