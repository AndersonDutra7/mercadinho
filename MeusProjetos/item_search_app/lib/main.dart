import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:item_search_app/screens/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "AIzaSyDF4In4B0QErY-UQ14eiJWkAo0xb3MPm88",
        appId: "1:745176648786:web:67c9f0950027ce0a1be38b",
        messagingSenderId: "745176648786",
        projectId: "item-search-app",
        authDomain: "item-search-app.firebaseapp.com",
        storageBucket: "item-search-app.firebasestorage.app",
      ),
    );
  } catch (e) {
    print("Erro ao inicializar o Firebase: $e");
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Remove o banner de debug
      title: 'Consulta Itens CD',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(), // Define a HomePage como tela inicial
    );
  }
}
