import 'package:flutter/material.dart';
import 'screens/login_screen.dart'; // Asegúrate de que esta línea no tenga error rojo

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'App Proyecto Final',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        // Esto ayuda a que los campos de texto se vean bien en todas las plataformas
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(),
          filled: true,
          fillColor: Colors.grey[100],
        ),
      ),
      home: LoginScreen(), // <--- AQUÍ LE DECIMOS QUE INICIE EN EL LOGIN
    );
  }
}