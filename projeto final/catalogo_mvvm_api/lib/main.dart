import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/produto_viewmodel.dart';
import 'viewmodels/tema_viewmodel.dart';
import 'views/home_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProdutoViewModel()..carregarProdutos()),
        ChangeNotifierProvider(create: (_) => TemaViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<TemaViewModel>().isDarkMode;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Catálogo',
      theme: isDarkMode ? ThemeData.dark(useMaterial3: true) : ThemeData.light(useMaterial3: true),
      home: const HomePage(),
    );
  }
}