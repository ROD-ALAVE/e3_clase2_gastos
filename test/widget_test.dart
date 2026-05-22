import 'package:e3_clase2_gastos/data/database/app_database.dart';
import 'package:e3_clase2_gastos/data/repositoryimpl/movimiento_repositoryimpl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:e3_clase2_gastos/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Inicializar base de datos de prueba
    final database = await $FloorAppDatabase.databaseBuilder('gastos_test_db.db').build();
    final repository = MovimientoRepositoryImpl(database.movimientoDao);

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(repository: repository));

    // Verify that our app loads (basic test)
    expect(find.text('Gestor de Gastos'), findsOneWidget);
  });
}