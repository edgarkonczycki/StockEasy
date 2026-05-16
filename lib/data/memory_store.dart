import 'package:flutter/material.dart';

class MemoryStore {
  // --- SINGLETON PATTERN ---
  // Isso garante que existirá apenas UMA instância dessa classe na memória
  static final MemoryStore _instance = MemoryStore._internal();
  factory MemoryStore() => _instance;
  MemoryStore._internal();

  // --- BANCO DE DADOS EM MEMÓRIA ---
  
  // Lista de Produtos com suporte a fotos (cores) e detalhes extras
  static List<Map<String, dynamic>> products = [
    {
      'name': 'Produto Exemplo',
      'quantity': 15,
      'color': Colors.blue,
      'serial': 'SN123456',
      'pallet': 'P-01'
    },
  ];

  // Histórico de Movimentações (Entradas e Saídas)
  static List<Map<String, dynamic>> movements = [
    {
      'name': 'Produto Exemplo',
      'quantity': 5,
      'type': 'entrada', // 'entrada' ou 'saida'
      'date': DateTime.now(),
    },
  ];

  // --- MÉTODOS DE AÇÃO (Lógica de Negócio) ---

  // Adiciona um novo produto
  static void addProduct(String name, int qty, {Color color = Colors.blueGrey, String serial = '', String pallet = ''}) {
    products.add({
      'name': name,
      'quantity': qty,
      'color': color,
      'serial': serial,
      'pallet': pallet,
    });
    
    // Registra a criação como uma entrada inicial
    addMovement(name, qty, 'entrada');
  }

  // Registra uma nova movimentação
  static void addMovement(String name, int qty, String type) {
    movements.add({
      'name': name,
      'quantity': qty,
      'type': type,
      'date': DateTime.now(),
    });
  }

  // Atualiza a quantidade de um produto existente (Saída ou Entrada)
  static void updateQuantity(String name, int amount, String type) {
    for (var p in products) {
      if (p['name'] == name) {
        if (type == 'entrada') {
          p['quantity'] += amount;
        } else {
          p['quantity'] -= amount;
        }
        addMovement(name, amount, type);
        break;
      }
    }
  }
}