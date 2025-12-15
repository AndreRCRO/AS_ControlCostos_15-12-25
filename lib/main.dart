import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'viewmodels/gastos_viewmodel.dart';
import 'viewmodels/categorias_viewmodel.dart';
import 'viewmodels/presupuesto_viewmodel.dart';
import 'views/home_view.dart';

import 'core/theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => GastosViewModel()..cargarGastos(),
        ),
        ChangeNotifierProvider(
          create: (_) => CategoriasViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => PresupuestoViewModel(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Control de Gastos',
      theme: AppTheme.lightTheme,
      home: const HomeView(),
    );
  }
}
