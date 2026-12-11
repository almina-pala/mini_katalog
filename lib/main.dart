import 'package:flutter/material.dart';

import 'screens/cart_page.dart';
import 'screens/detail_page.dart';
import 'screens/home_page.dart';
import 'screens/product_list_page.dart';

void main() => runApp(const MiniKatalogApp());

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
          scrolledUnderElevation: 0,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => const HomePage(),
        '/products': (_) => const ProductListPage(),
        '/detail': (_) => const DetailPage(),
        '/cart': (_) => const CartPage(),
      },
    );
  }
}
