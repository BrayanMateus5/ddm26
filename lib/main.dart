import 'package:ddm26/screens/principal.dart';
import 'package:ddm26/screens/segunda.dart';
import 'package:ddm26/screens/terceira.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

void main() {
  //shared preferences:
  //forma simples de persistir dados
  //chave - valor
  runApp(MainApp());
}

class MainApp extends StatelessWidget {
  MainApp({super.key});

  final GoRouter router = GoRouter(
    routes: [
      GoRoute(path: '/', builder: (context, state) => const Principal()),
      GoRoute(path: '/segunda', builder: (context, state) => Segunda()),
      GoRoute(path: '/terceira', builder: (context, state) => Terceira()),
    ],
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: "Algum titulo aí",
      routerConfig: router,
    );
  }
}
