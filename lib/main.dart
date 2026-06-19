import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:furniture_app/router%20page/app_router.dart';



void main() {
  runApp(

    // Enables Riverpod throughout the app
    const ProviderScope(
      child: FurnitureApp(),
    ),
  );
}

class FurnitureApp extends StatelessWidget {
  const FurnitureApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(

      // Removes debug banner
      debugShowCheckedModeBanner: false,

      title: 'Furniture Store',

      theme: ThemeData(
        primarySwatch: Colors.brown,
        fontFamily: 'Roboto',
      ),

      // Uses GoRouter
      routerConfig: appRouter,
    );
  }
}