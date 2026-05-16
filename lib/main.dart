import 'package:flutter/material.dart';

// Importações das suas telas
import 'screens/home_screen.dart';
import 'screens/product_list_screen.dart';
import 'screens/add_product_screen.dart';
import 'screens/movement_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/alerts_screen.dart';

void main() {
  runApp(const StockEasyApp());
}

class StockEasyApp extends StatelessWidget {
  const StockEasyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'StockEasy',
      theme: ThemeData(
        primaryColor: const Color(0xFF3B71CA),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),

      initialRoute: '/',

      // Ajustei os nomes abaixo para baterem com o erro que você recebeu
      routes: {
        '/': (context) => const HomeScreen(),
        '/products': (context) => const ProductListScreen(), // Antes estava /estoque
        '/inventory': (context) => const ProductListScreen(), // Por segurança
        '/add': (context) => const AddProductScreen(),
        '/movement': (context) => const MovementScreen(),   // Antes estava /movimentacoes
        '/movements': (context) => const MovementScreen(),  // Por segurança
        '/profile': (context) => const ProfileScreen(),
        '/alerts': (context) => const AlertsScreen(),
      },
    );
  }
}