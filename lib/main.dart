import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

// Importações corretas baseadas na estrutura de pastas da sua imagem
import 'package:mobil_flow/screens/login_screen.dart';
import 'package:mobil_flow/screens/user_dashboard_screen.dart';
import 'package:mobil_flow/screens/owner_dashboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ExecutandoApp());
}

class ExecutandoApp extends StatelessWidget {
  const ExecutandoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Móbil Flow',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF4A77AE), // Cor azul oficial do seu layout
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF4A77AE),
          foregroundColor: Colors.white,
        ),
      ),
      home: FutureBuilder(
        future: Firebase.initializeApp(
          options: const FirebaseOptions(
            apiKey: "AIzaSyDy8NLt8wn_LvLLPEgH7FTdlkPcrQuSlPM",
            authDomain: "mobil-flow-195c5.firebaseapp.com",
            projectId: "mobil-flow-195c5",
            storageBucket: "mobil-flow-195c5.firebasestorage.app",
            messagingSenderId: "421920437306",
            appId: "1:421920437306:web:942c7834618030a414f103",
          ),
        ),
        builder: (context, snapshot) {
          // Se houver algum erro de conexão com as chaves do Firebase
          if (snapshot.hasError) {
            return Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Text(
                    'Erro ao conectar com o Firebase:\n${snapshot.error}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.red, 
                      fontSize: 16, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }

          // Quando o Firebase conectar com sucesso, inicia pela LoginScreen
          if (snapshot.connectionState == ConnectionState.done) {
            return const LoginScreen();
          }

          // Enquanto carrega o banco de dados, exibe o loading centralizado
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF4A77AE)),
              ),
            ),
          );
        },
      ),
    );
  }
}