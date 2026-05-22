import 'package:flutter/material.dart';
import '../../models/enums/TipoMovimiento.dart';

class ColorUtils {
  static Color getColorByTipo(TipoMovimiento tipo) {
    switch (tipo) {
      case TipoMovimiento.ingreso:
        return Colors.green;
      case TipoMovimiento.gasto:
        return Colors.red;
      case TipoMovimiento.deuda:
        return Colors.orange;
    }
  }

  static IconData getIconByTipo(TipoMovimiento tipo) {
    switch (tipo) {
      case TipoMovimiento.ingreso:
        return Icons.arrow_upward;
      case TipoMovimiento.gasto:
        return Icons.arrow_downward;
      case TipoMovimiento.deuda:
        return Icons.account_balance;
    }
  }
}