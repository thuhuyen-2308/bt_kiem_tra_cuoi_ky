import 'package:btktracuoiki/view/screens/home_screens.dart';
import 'package:btktracuoiki/view/screens/login_screens.dart';
import 'package:btktracuoiki/view/screens/register_screen.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Herbal Garden',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),

      initialRoute: '/login_form', 
      
      routes: {
        '/login_form': (context) => const LoginScreen(),
        '/register_form': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(), 
      },
      //home: const HomeScreen(),            
    );
  }
}