import 'package:floor/floor.dart';
import '../../models/entity/Movimiento.dart';
import '../../models/enums/TipoMovimiento.dart';

@dao
abstract class MovimientoDao {
  @insert
  Future<void> insertMovimiento(Movimiento movimiento);

  @update
  Future<void> updateMovimiento(Movimiento movimiento);

  @delete
  Future<void> deleteMovimiento(Movimiento movimiento);

  @Query('SELECT * FROM Movimiento WHERE id = :id')
  Future<Movimiento?> getMovimientoById(int id);

  @Query('SELECT * FROM Movimiento ORDER BY fecha DESC')
  Future<List<Movimiento>> getAllMovimientos();

  @Query('SELECT * FROM Movimiento WHERE tipo = :tipo ORDER BY fecha DESC')
  Future<List<Movimiento>> getMovimientosByTipo(TipoMovimiento tipo);
}