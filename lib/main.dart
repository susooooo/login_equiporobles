import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo)),
      home: Pantallalogin(),
    );
  }
}

class Pantallalogin extends StatefulWidget {
  const Pantallalogin({super.key});

  @override
  State<Pantallalogin> createState() => _PantallaloginState();
}

class _PantallaloginState extends State<Pantallalogin> {
  final correoCrtl = TextEditingController();
  final contraCrtl = TextEditingController();
  bool isLogin = true;

  Future<void> submit() async {
    try {
      final conexion = FirebaseAuth.instance;
      if (isLogin) {
        await conexion.signInWithEmailAndPassword(
          email: correoCrtl.text,
          password: contraCrtl.text,
        );
      } else {
        await conexion.createUserWithEmailAndPassword(
          email: correoCrtl.text,
          password: contraCrtl.text,
        );
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Inicio de sesión exitoso'),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error al iniciar sesión: $e'),
          ),
        );
      }
    }
    // Aquí puedes agregar la lógica para iniciar sesión con Firebase Authentication
    // utilizando el correo y la contraseña proporcionados por el usuario.
  } 
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(25),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.people, size: 80, color: Colors.blue),
              Text(isLogin ? "Bienvenido" : "Registro", style:
              TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),
              TextField(
                controller: correoCrtl,
                decoration: InputDecoration(
                  labelText: "Correo",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 15),
              TextField(
                controller: contraCrtl,obscureText: true,
                decoration: InputDecoration(
                  labelText: "Contraseña",
                  border: OutlineInputBorder(),
                )  
              ),
              SizedBox(height: 20), 
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: submit,
                  child: Text(isLogin ? "Iniciar sesión" : "Registrarse"),
                ),
              ),
              TextButton(
                onPressed: () => setState(() => isLogin = !isLogin),
                child: Text(isLogin ? "¿No tienes una cuenta? Regístrate" : "¿Ya tienes una cuenta? Inicia sesión"),
              ),

            ],
          ),
        )
        )
      );
  }
}



