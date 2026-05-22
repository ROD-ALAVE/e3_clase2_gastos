import '../../models/entity/Movimiento.dart';
import '../../models/enums/TipoMovimiento.dart';

abstract class MovimientoRepository {
  Future<void> insertMovimiento(Movimiento movimiento);
  Future<void> updateMovimiento(Movimiento movimiento);
  Future<void> deleteMovimiento(Movimiento movimiento);
  Future<Movimiento?> getMovimientoById(int id);
  Future<List<Movimiento>> getAllMovimientos();
  Future<List<Movimiento>> getMovimientosByTipo(TipoMovimiento tipo);
}