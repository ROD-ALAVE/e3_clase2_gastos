import '../../domain/repository/movimiento_repository.dart';
import '../../models/entity/Movimiento.dart';
import '../../models/enums/TipoMovimiento.dart';
import '../dao/movimiento_dao.dart';

class MovimientoRepositoryImpl implements MovimientoRepository {
  final MovimientoDao movimientoDao;

  MovimientoRepositoryImpl(this.movimientoDao);

  @override
  Future<void> insertMovimiento(Movimiento movimiento) async {
    await movimientoDao.insertMovimiento(movimiento);
  }

  @override
  Future<void> updateMovimiento(Movimiento movimiento) async {
    await movimientoDao.updateMovimiento(movimiento);
  }

  @override
  Future<void> deleteMovimiento(Movimiento movimiento) async {
    await movimientoDao.deleteMovimiento(movimiento);
  }

  @override
  Future<Movimiento?> getMovimientoById(int id) async {
    return await movimientoDao.getMovimientoById(id);
  }

  @override
  Future<List<Movimiento>> getAllMovimientos() async {
    return await movimientoDao.getAllMovimientos();
  }

  @override
  Future<List<Movimiento>> getMovimientosByTipo(TipoMovimiento tipo) async {
    return await movimientoDao.getMovimientosByTipo(tipo);
  }
}