import 'package:e3_clase2_gastos/vista/provider/movimiento_provider.dart';
import 'package:e3_clase2_gastos/vista/screen/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/database/app_database.dart';
import 'data/repositoryimpl/movimiento_repositoryimpl.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = await $FloorAppDatabase.databaseBuilder('gastos_db.db').build();
  final repository = MovimientoRepositoryImpl(database.movimientoDao);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final MovimientoRepositoryImpl repository;

  const MyApp({required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MovimientoProvider(repository),
        ),
      ],
      child: MaterialApp(
        title: 'Gestor de Gastos',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: HomeScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}