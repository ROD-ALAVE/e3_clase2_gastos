import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../models/enums/TipoMovimiento.dart';
import '../provider/movimiento_provider.dart';

void showFilterDialog(BuildContext context) {
  showModalBottomSheet(
    context: context,
    builder: (context) => Container(
      padding: EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildFilterOption(
            context: context,
            icon: Icons.all_inclusive,
            title: 'Todos',
            color: null,
            tipo: null,
          ),
          _buildFilterOption(
            context: context,
            icon: Icons.arrow_upward,
            title: 'Solo Ingresos',
            color: Colors.green,
            tipo: TipoMovimiento.ingreso,
          ),
          _buildFilterOption(
            context: context,
            icon: Icons.arrow_downward,
            title: 'Solo Egresos',
            color: Colors.red,
            tipo: TipoMovimiento.gasto,
          ),
          _buildFilterOption(
            context: context,
            icon: Icons.account_balance,
            title: 'Solo Deudas',
            color: Colors.orange,
            tipo: TipoMovimiento.deuda,
          ),
        ],
      ),
    ),
  );
}

Widget _buildFilterOption({
  required BuildContext context,
  required IconData icon,
  required String title,
  Color? color,
  TipoMovimiento? tipo,
}) {
  return ListTile(
    leading: Icon(icon, color: color),
    title: Text(title),
    onTap: () {
      final provider = Provider.of<MovimientoProvider>(context, listen: false);
      if (tipo == null) {
        provider.loadMovimientos();
      } else {
        provider.loadMovimientosByTipo(tipo);
      }
      Navigator.pop(context);
    },
  );
}