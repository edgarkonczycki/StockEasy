import 'package:flutter/material.dart';
import '../data/memory_store.dart';

class ProductListScreen extends StatefulWidget {
  const ProductListScreen({super.key});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  String search = '';

  @override
  Widget build(BuildContext context) {
    final products = MemoryStore.products;
    final filtered = products.where((p) => 
      p['name'].toString().toLowerCase().contains(search.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text('Estoque', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white, 
        elevation: 0,
      ),
      body: Column(
        children: [
          // Barra de Busca
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (v) => setState(() => search = v),
              decoration: InputDecoration(
                hintText: 'Procurar produto...',
                prefixIcon: const Icon(Icons.search),
                filled: true, 
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
            ),
          ),
          // Lista de Cards
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final p = filtered[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                  child: Row(
                    children: [
                      // Miniatura da Foto (Cor simulada)
                      Container(
                        width: 50, height: 50,
                        decoration: BoxDecoration(
                          color: p['color'] ?? Colors.blueGrey, 
                          borderRadius: BorderRadius.circular(8)
                        ),
                        child: const Icon(Icons.inventory_2, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 15),
                      // Dados do Produto
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p['name'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                            Text('Qtd: ${p['quantity']}', style: const TextStyle(color: Colors.grey)),
                          ],
                        ),
                      ),
                      // Botão Editar (Envia o produto para a outra tela)
                      IconButton(
                        icon: const Icon(Icons.edit_outlined, color: Color(0xFF3B71CA)),
                        onPressed: () {
                          Navigator.pushNamed(context, '/add', arguments: p)
                              .then((_) => setState(() {}));
                        },
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF3B71CA),
        onPressed: () => Navigator.pushNamed(context, '/add').then((_) => setState(() {})),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}