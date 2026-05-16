import 'package:flutter/material.dart';
import '../data/memory_store.dart';

class MovementScreen extends StatefulWidget {
  const MovementScreen({super.key});

  @override
  State<MovementScreen> createState() => _MovementScreenState();
}

class _MovementScreenState extends State<MovementScreen> {
  String filtro = 'todos'; // Pode ser 'todos', 'entrada' ou 'saida'

  @override
  Widget build(BuildContext context) {
    // Filtra a lista conforme o botão clicado
    final lista = MemoryStore.movements.where((m) {
      return filtro == 'todos' || m['type'] == filtro;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Movimentações')),
      body: Column(
        children: [
          // 1. Botões de Filtro
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton(onPressed: () => setState(() => filtro = 'todos'), child: const Text('Todos')),
              TextButton(onPressed: () => setState(() => filtro = 'entrada'), child: const Text('Entradas')),
              TextButton(onPressed: () => setState(() => filtro = 'saida'), child: const Text('Saídas')),
            ],
          ),
          // 2. Lista de Movimentos
          Expanded(
            child: ListView.builder(
              itemCount: lista.length,
              itemBuilder: (context, i) {
                final m = lista[i];
                final isEntrada = m['type'] == 'entrada';

                return ListTile(
                  leading: Icon(
                    isEntrada ? Icons.add_circle : Icons.remove_circle,
                    color: isEntrada ? Colors.green : Colors.red,
                  ),
                  title: Text(m['name']),
                  subtitle: const Text('Hoje'),
                  trailing: Text(
                    '${isEntrada ? "+" : "-"}${m['quantity']}',
                    style: TextStyle(fontWeight: FontWeight.bold, color: isEntrada ? Colors.green : Colors.red),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}