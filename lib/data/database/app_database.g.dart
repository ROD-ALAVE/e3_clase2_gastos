// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// **************************************************************************
// FloorGenerator
// **************************************************************************

abstract class $AppDatabaseBuilderContract {
  /// Adds migrations to the builder.
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations);

  /// Adds a database [Callback] to the builder.
  $AppDatabaseBuilderContract addCallback(Callback callback);

  /// Creates the database and initializes it.
  Future<AppDatabase> build();
}

// ignore: avoid_classes_with_only_static_members
class $FloorAppDatabase {
  /// Creates a database builder for a persistent database.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract databaseBuilder(String name) =>
      _$AppDatabaseBuilder(name);

  /// Creates a database builder for an in memory database.
  /// Information stored in an in memory database disappears when the process is killed.
  /// Once a database is built, you should keep a reference to it and re-use it.
  static $AppDatabaseBuilderContract inMemoryDatabaseBuilder() =>
      _$AppDatabaseBuilder(null);
}

class _$AppDatabaseBuilder implements $AppDatabaseBuilderContract {
  _$AppDatabaseBuilder(this.name);

  final String? name;

  final List<Migration> _migrations = [];

  Callback? _callback;

  @override
  $AppDatabaseBuilderContract addMigrations(List<Migration> migrations) {
    _migrations.addAll(migrations);
    return this;
  }

  @override
  $AppDatabaseBuilderContract addCallback(Callback callback) {
    _callback = callback;
    return this;
  }

  @override
  Future<AppDatabase> build() async {
    final path = name != null
        ? await sqfliteDatabaseFactory.getDatabasePath(name!)
        : ':memory:';
    final database = _$AppDatabase();
    database.database = await database.open(
      path,
      _migrations,
      _callback,
    );
    return database;
  }
}

class _$AppDatabase extends AppDatabase {
  _$AppDatabase([StreamController<String>? listener]) {
    changeListener = listener ?? StreamController<String>.broadcast();
  }

  MovimientoDao? _movimientoDaoInstance;

  Future<sqflite.Database> open(
    String path,
    List<Migration> migrations, [
    Callback? callback,
  ]) async {
    final databaseOptions = sqflite.OpenDatabaseOptions(
      version: 1,
      onConfigure: (database) async {
        await database.execute('PRAGMA foreign_keys = ON');
        await callback?.onConfigure?.call(database);
      },
      onOpen: (database) async {
        await callback?.onOpen?.call(database);
      },
      onUpgrade: (database, startVersion, endVersion) async {
        await MigrationAdapter.runMigrations(
            database, startVersion, endVersion, migrations);

        await callback?.onUpgrade?.call(database, startVersion, endVersion);
      },
      onCreate: (database, version) async {
        await database.execute(
            'CREATE TABLE IF NOT EXISTS `Movimiento` (`id` INTEGER PRIMARY KEY AUTOINCREMENT, `monto` REAL NOT NULL, `descripcion` TEXT NOT NULL, `fecha` INTEGER NOT NULL, `tipo` INTEGER NOT NULL, `categoria` TEXT NOT NULL, `imagenUrl` TEXT)');

        await callback?.onCreate?.call(database, version);
      },
    );
    return sqfliteDatabaseFactory.openDatabase(path, options: databaseOptions);
  }

  @override
  MovimientoDao get movimientoDao {
    return _movimientoDaoInstance ??= _$MovimientoDao(database, changeListener);
  }
}

class _$MovimientoDao extends MovimientoDao {
  _$MovimientoDao(
    this.database,
    this.changeListener,
  )   : _queryAdapter = QueryAdapter(database),
        _movimientoInsertionAdapter = InsertionAdapter(
            database,
            'Movimiento',
            (Movimiento item) => <String, Object?>{
                  'id': item.id,
                  'monto': item.monto,
                  'descripcion': item.descripcion,
                  'fecha': item.fecha,
                  'tipo': item.tipo.index,
                  'categoria': item.categoria,
                  'imagenUrl': item.imagenUrl
                }),
        _movimientoUpdateAdapter = UpdateAdapter(
            database,
            'Movimiento',
            ['id'],
            (Movimiento item) => <String, Object?>{
                  'id': item.id,
                  'monto': item.monto,
                  'descripcion': item.descripcion,
                  'fecha': item.fecha,
                  'tipo': item.tipo.index,
                  'categoria': item.categoria,
                  'imagenUrl': item.imagenUrl
                }),
        _movimientoDeletionAdapter = DeletionAdapter(
            database,
            'Movimiento',
            ['id'],
            (Movimiento item) => <String, Object?>{
                  'id': item.id,
                  'monto': item.monto,
                  'descripcion': item.descripcion,
                  'fecha': item.fecha,
                  'tipo': item.tipo.index,
                  'categoria': item.categoria,
                  'imagenUrl': item.imagenUrl
                });

  final sqflite.DatabaseExecutor database;

  final StreamController<String> changeListener;

  final QueryAdapter _queryAdapter;

  final InsertionAdapter<Movimiento> _movimientoInsertionAdapter;

  final UpdateAdapter<Movimiento> _movimientoUpdateAdapter;

  final DeletionAdapter<Movimiento> _movimientoDeletionAdapter;

  @override
  Future<Movimiento?> getMovimientoById(int id) async {
    return _queryAdapter.query('SELECT * FROM Movimiento WHERE id = ?1',
        mapper: (Map<String, Object?> row) => Movimiento(
            id: row['id'] as int?,
            monto: row['monto'] as double,
            descripcion: row['descripcion'] as String,
            fecha: row['fecha'] as int,
            tipo: TipoMovimiento.values[row['tipo'] as int],
            categoria: row['categoria'] as String,
            imagenUrl: row['imagenUrl'] as String?),
        arguments: [id]);
  }

  @override
  Future<List<Movimiento>> getAllMovimientos() async {
    return _queryAdapter.queryList(
        'SELECT * FROM Movimiento ORDER BY fecha DESC',
        mapper: (Map<String, Object?> row) => Movimiento(
            id: row['id'] as int?,
            monto: row['monto'] as double,
            descripcion: row['descripcion'] as String,
            fecha: row['fecha'] as int,
            tipo: TipoMovimiento.values[row['tipo'] as int],
            categoria: row['categoria'] as String,
            imagenUrl: row['imagenUrl'] as String?));
  }

  @override
  Future<List<Movimiento>> getMovimientosByTipo(TipoMovimiento tipo) async {
    return _queryAdapter.queryList(
        'SELECT * FROM Movimiento WHERE tipo = ?1 ORDER BY fecha DESC',
        mapper: (Map<String, Object?> row) => Movimiento(
            id: row['id'] as int?,
            monto: row['monto'] as double,
            descripcion: row['descripcion'] as String,
            fecha: row['fecha'] as int,
            tipo: TipoMovimiento.values[row['tipo'] as int],
            categoria: row['categoria'] as String,
            imagenUrl: row['imagenUrl'] as String?),
        arguments: [tipo.index]);
  }

  @override
  Future<void> insertMovimiento(Movimiento movimiento) async {
    await _movimientoInsertionAdapter.insert(
        movimiento, OnConflictStrategy.abort);
  }

  @override
  Future<void> updateMovimiento(Movimiento movimiento) async {
    await _movimientoUpdateAdapter.update(movimiento, OnConflictStrategy.abort);
  }

  @override
  Future<void> deleteMovimiento(Movimiento movimiento) async {
    await _movimientoDeletionAdapter.delete(movimiento);
  }
}
