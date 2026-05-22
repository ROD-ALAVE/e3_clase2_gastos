import 'dart:async';

import 'package:floor/floor.dart';
import 'package:sqflite/sqflite.dart' as sqflite;
import '../../models/entity/Movimiento.dart';
import '../../models/enums/TipoMovimiento.dart';
import '../dao/movimiento_dao.dart';

part 'app_database.g.dart';

@Database(version: 1, entities: [Movimiento])
abstract class AppDatabase extends FloorDatabase {
  MovimientoDao get movimientoDao;
}