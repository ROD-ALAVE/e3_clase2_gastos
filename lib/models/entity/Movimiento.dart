

import 'package:floor/floor.dart';

import '../enums/TipoMovimiento.dart';

@entity
class Movimiento {
  @PrimaryKey(autoGenerate: true)
  final int? id;

  final double monto;
  final String descripcion;
  final int fecha;
  final TipoMovimiento tipo;
  final String categoria;
  final String? imagenUrl;

  Movimiento({
    this.id,
    required this.monto,
    required this.descripcion,
    required this.fecha,
    required this.tipo,
    required this.categoria,
    this.imagenUrl,
  });
}