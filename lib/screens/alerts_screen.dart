import 'package:flutter/material.dart';
import '../data/memory_store.dart';

class AlertsScreen extends StatelessWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final products = MemoryStore.products;

    // 🔥 alertas reais: estoque baixo
    final lowStock = products
        .where((p) => (p['quantity'] as int) <= 3)
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7FA),
        elevation: 0,
        title: const Text(
          'Alertas',
          style: TextStyle(color: Colors.black),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: lowStock.isEmpty
            ? const Center(
                child: Text('Nenhum alerta no momento'),
              )
            : ListView.builder(
                itemCount: lowStock.length,
                itemBuilder: (context, index) {
                  final item = lowStock[index];

                  return _buildAlertCard(
                    name: item['name'],
                    quantity: item['quantity'],
                  );
                },
              ),
      ),
    );
  }

  Widget _buildAlertCard({
    required String name,
    required int quantity,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Colors.red),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  'Estoque baixo: $quantity unidades',
                  style: const TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ],
            ),
          ),

          const Text(
            'CRÍTICO',
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}