import 'package:flutter/material.dart';

class EmptyState extends StatelessWidget {
  final VoidCallback onPressed;

  const EmptyState({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.receipt, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No hay movimientos',
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
          SizedBox(height: 16),
          ElevatedButton(
            onPressed: onPressed,
            child: Text('Agregar primer movimiento'),
          ),
        ],
      ),
    );
  }
}