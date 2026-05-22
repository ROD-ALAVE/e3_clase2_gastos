import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/entity/Movimiento.dart';
import '../../models/enums/TipoMovimiento.dart';
import '../provider/movimiento_provider.dart';

class AddMovimientoScreen extends StatefulWidget {
  final Movimiento? movimiento;

  const AddMovimientoScreen({super.key, this.movimiento});

  @override
  State<AddMovimientoScreen> createState() => _AddMovimientoScreenState();
}

class _AddMovimientoScreenState extends State<AddMovimientoScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descripcionController = TextEditingController();
  final _montoController = TextEditingController();
  final _categoriaController = TextEditingController();

  TipoMovimiento? _selectedTipo;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.movimiento != null) {
      _descripcionController.text = widget.movimiento!.descripcion;
      _montoController.text = widget.movimiento!.monto.toString();
      _categoriaController.text = widget.movimiento!.categoria;
      _selectedTipo = widget.movimiento!.tipo;
      _selectedDate = DateTime.fromMillisecondsSinceEpoch(widget.movimiento!.fecha);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.movimiento == null ? 'Agregar Movimiento' : 'Editar Movimiento'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<TipoMovimiento>(
                value: _selectedTipo,
                decoration: InputDecoration(
                  labelText: 'Tipo',
                  border: OutlineInputBorder(),
                ),
                items: TipoMovimiento.values.map((tipo) {
                  return DropdownMenuItem(
                    value: tipo,
                    child: Row(
                      children: [
                        Icon(
                          tipo == TipoMovimiento.ingreso
                              ? Icons.arrow_upward
                              : tipo == TipoMovimiento.gasto
                              ? Icons.arrow_downward
                              : Icons.account_balance,
                          color: tipo == TipoMovimiento.ingreso
                              ? Colors.green
                              : tipo == TipoMovimiento.gasto
                              ? Colors.red
                              : Colors.orange,
                        ),
                        SizedBox(width: 8),
                        Text(tipo.toString().split('.').last),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedTipo = value;
                  });
                },
                validator: (value) {
                  if (value == null) return 'Seleccione un tipo';
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _descripcionController,
                decoration: InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese una descripción';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _montoController,
                decoration: InputDecoration(
                  labelText: 'Monto',
                  prefixText: 'Bs ',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingrese un monto';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Ingrese un número válido';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              TextFormField(
                controller: _categoriaController,
                decoration: InputDecoration(
                  labelText: 'Categoría',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              ListTile(
                title: Text('Fecha'),
                subtitle: Text(_formatDate(_selectedDate)),
                trailing: Icon(Icons.calendar_today),
                onTap: _selectDate,
              ),
              SizedBox(height: 24),
              ElevatedButton(
                onPressed: _saveMovimiento,
                child: Text(widget.movimiento == null ? 'Guardar' : 'Actualizar'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 48),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (date != null) {
      setState(() {
        _selectedDate = date;
      });
    }
  }

  void _saveMovimiento() async {
    if (_formKey.currentState!.validate()) {
      final movimiento = Movimiento(
        id: widget.movimiento?.id,
        monto: double.parse(_montoController.text),
        descripcion: _descripcionController.text,
        fecha: _selectedDate.millisecondsSinceEpoch,
        tipo: _selectedTipo!,
        categoria: _categoriaController.text,
        imagenUrl: null,
      );

      final provider = Provider.of<MovimientoProvider>(context, listen: false);
      bool success;

      if (widget.movimiento == null) {
        success = await provider.addMovimiento(movimiento);
      } else {
        success = await provider.updateMovimiento(movimiento);
      }

      if (success) {
        Navigator.pop(context, true);
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error al guardar: ${provider.errorMessage}')),
        );
      }
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  void dispose() {
    _descripcionController.dispose();
    _montoController.dispose();
    _categoriaController.dispose();
    super.dispose();
  }
}
