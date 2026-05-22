import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/entity/Movimiento.dart';
import '../provider/movimiento_provider.dart';
import '../widget/filtro_dialog.dart';
import '../widget/movimiento_card.dart';
import '../widget/vacio_state.dart';
import 'add_movimiento_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Gestor de Gastos'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () => showFilterDialog(context),
          ),
        ],
      ),
      body: Consumer<MovimientoProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return _buildErrorView(provider);
          }

          if (provider.movimientos.isEmpty) {
            return EmptyState(
              onPressed: () => _navigateToAddMovimiento(context),
            );
          }

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          size: 32,
                          color: Colors.blue[700],
                        ),
                        SizedBox(width: 12),
                        Text(
                          "Saldo disponible",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.blue[700],
                          ),
                        ),
                      ],
                    ),
                    Text(
                      "Bs${provider.saldo.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: provider.saldo >= 0
                            ? Colors.green[700]
                            : Colors.red[700],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => provider.loadMovimientos(),
                  child: ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: provider.movimientos.length,
                    itemBuilder: (context, index) {
                      final movimiento = provider.movimientos[index];
                      return MovimientoCard(
                        movimiento: movimiento,
                        onDelete: () => provider.deleteMovimiento(movimiento),
                        onEdit: () => _navigateToEditMovimiento(
                          context,
                          movimiento,
                          provider,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToAddMovimiento(context),
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: Colors.blue[700],
      ),
    );
  }

  Widget _buildErrorView(MovimientoProvider provider) {
    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Error: ${provider.errorMessage}',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () => provider.loadMovimientos(),
              child: Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToAddMovimiento(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => AddMovimientoScreen()),
    );
    if (result == true) {
      Provider.of<MovimientoProvider>(context, listen: false).loadMovimientos();
    }
  }

  void _navigateToEditMovimiento(
    BuildContext context,
    Movimiento movimiento,
    MovimientoProvider provider,
  ) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddMovimientoScreen(movimiento: movimiento),
      ),
    );
    if (result == true) {
      provider.loadMovimientos();
    }
  }
}
