import 'package:flutter/material.dart';
import 'package:untitled24/favorite_provider.dart';
import 'package:untitled24/main_page.dart';
import 'package:untitled24/order_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(ShopApp());
}

class ShopApp extends StatelessWidget {
  const ShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (_) => FavoriteProvider()),
        // boshqalar...
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const MainPage(),
        routes:{ MainPage.id:(context) => MainPage()},
      ),
    );
  }
}