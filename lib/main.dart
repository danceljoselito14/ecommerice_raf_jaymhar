import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shopping_app/providers/cart_provider.dart';
import 'package:shopping_app/screens/auth/login_screen.dart';

void main() {
  
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PnS',
      theme: ThemeData(
        useMaterial3: true,
       
        primaryColor: const Color.fromARGB(255, 35, 32, 32)
      
        ),
      home: LoginScreen(),
    );
  }
}
