import 'package:flutter/material.dart';

// Importe as classes de cada página que você criou
import 'package:feiragreen_test/screens/login.dart';
import 'package:feiragreen_test/screens/registro.dart';
import 'package:feiragreen_test/screens/home.dart';
import 'package:feiragreen_test/screens/carrinho.dart';
import 'package:feiragreen_test/screens/produto.dart';
import 'package:feiragreen_test/screens/perfil.dart';

void main() {
  runApp(const FeiraGreenApp());
}

class FeiraGreenApp extends StatelessWidget {
  const FeiraGreenApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // <- remove a palavra DEBUG
      title: 'FeiraGreen',
      theme: ThemeData(
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        textTheme: const TextTheme(
          bodyLarge: TextStyle(fontFamily: 'Roboto'),
          bodyMedium: TextStyle(fontFamily: 'Roboto'),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomePage(),
        '/login': (context) => LoginPage(),
        '/register': (context) => CreateAccountPage(),
        '/cart': (context) => ShoppingCartPage(),
        '/product': (context) => ProductDetailPage(),
        '/profile': (context) => MyProfilePage(),
      },
    );
  }
}
