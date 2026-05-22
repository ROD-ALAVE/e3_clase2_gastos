import 'package:flutter/material.dart';
import '../../../models/entity/Movimiento.dart';
import '../../../utils/date_utils.dart';
import '../../../utils/color_utils.dart';

class MovimientoCard extends StatelessWidget {
  final Movimiento movimiento;
  final VoidCallback onDelete;
  final VoidCallback onEdit;

  const MovimientoCard({
    super.key,
    required this.movimiento,
    required this.onDelete,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final color = ColorUtils.getColorByTipo(movimiento.tipo);
    final icon = ColorUtils.getIconByTipo(movimiento.tipo);

    return Card(
      margin: EdgeInsets.only(bottom: 12),
      child: Dismissible(
        key: Key(movimiento.id.toString()),
        background: Container(
          color: Colors.red,
          alignment: Alignment.centerRight,
          padding: EdgeInsets.only(right: 20),
          child: Icon(Icons.delete, color: Colors.white),
        ),
        direction: DismissDirection.endToStart,
        confirmDismiss: (direction) async {
          return await showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Eliminar'),
              content: Text('¿Eliminar este movimiento?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context, false),
                  child: Text('Cancelar'),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context, true),
                  child: Text('Eliminar'),
                ),
              ],
            ),
          );
        },
        onDismissed: (direction) => onDelete(),
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: color.withOpacity(0.1),
            child: Icon(icon, color: color),
          ),
          title: Text(
            movimiento.descripcion,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            FechaUtils.formatDate(movimiento.fecha),
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Bs ${movimiento.monto.toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              if (movimiento.categoria.isNotEmpty)
                Text(
                  movimiento.categoria,
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
            ],
          ),
          onTap: onEdit,
        ),
      ),
    );
  }
}