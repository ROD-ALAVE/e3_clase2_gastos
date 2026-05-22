import 'package:flutter/material.dart';

import '../../domain/repository/movimiento_repository.dart';
import '../../models/entity/Movimiento.dart';
import '../../models/enums/TipoMovimiento.dart';

class MovimientoProvider extends ChangeNotifier {
  final MovimientoRepository repository;

  List<Movimiento> _movimientos = [];
  bool _isLoading = false;
  String? _errorMessage;
  double _saldo = 0.0;

  MovimientoProvider(this.repository) {
    loadMovimientos();
  }

  // Getters
  List<Movimiento> get movimientos => _movimientos;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  double get saldo => _saldo;

  // Cargar todos los movimientos
  Future<void> loadMovimientos() async {
    _setLoading(true);
    try {
      _movimientos = await repository.getAllMovimientos();
      _errorMessage = null;
      _saldo = _calcularSaldoGlobal();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Cargar por tipo
  Future<void> loadMovimientosByTipo(TipoMovimiento tipo) async {
    _setLoading(true);
    try {
      _movimientos = await repository.getMovimientosByTipo(tipo);
      _errorMessage = null;
      // El saldo global se mantiene o se recalcula si se desea
      _saldo = _calcularSaldoGlobal();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  // Agregar movimiento
  Future<bool> addMovimiento(Movimiento movimiento) async {
    _setLoading(true);
    try {
      await repository.insertMovimiento(movimiento);
      await loadMovimientos();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Actualizar movimiento
  Future<bool> updateMovimiento(Movimiento movimiento) async {
    _setLoading(true);
    try {
      await repository.updateMovimiento(movimiento);
      await loadMovimientos();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Eliminar movimiento
  Future<bool> deleteMovimiento(Movimiento movimiento) async {
    _setLoading(true);
    try {
      await repository.deleteMovimiento(movimiento);
      await loadMovimientos();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Obtener total por tipo
  double getTotalByTipo(TipoMovimiento tipo) {
    return _movimientos
        .where((m) => m.tipo == tipo)
        .fold(0.0, (sum, m) => sum + m.monto);
  }

  // Método privado para calcular el saldo basado en la lista actual
  double _calcularSaldoGlobal() {
    double ingresos = 0;
    double gastos = 0;
    double deudas = 0;

    for (var m in _movimientos) {
      if (m.tipo == TipoMovimiento.ingreso) {
        ingresos += m.monto;
      } else if (m.tipo == TipoMovimiento.gasto) {
        gastos += m.monto;
      } else if (m.tipo == TipoMovimiento.deuda) {
        deudas += m.monto;
      }
    }
    return ingresos - gastos - deudas;
  }

  // Mantengo este por compatibilidad si se usa en la vista
  double obtSaldoTotal() => _calcularSaldoGlobal();

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
