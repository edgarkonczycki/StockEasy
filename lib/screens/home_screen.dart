import 'package:flutter/material.dart';
import '../data/memory_store.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Garante que a tela atualize os dados assim que terminar de carregar
    WidgetsBinding.instance.addPostFrameCallback((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    // Atalhos para as listas do seu "Banco de Dados" (MemoryStore)
    final products = MemoryStore.products;
    final movements = MemoryStore.movements;

    // --- LÓGICA DE CÁLCULO DOS INDICADORES ---
    // Soma todas as quantidades de todos os produtos
    final totalStock = products.fold<int>(0, (sum, item) => sum + (item['quantity'] as int));
    // Filtra produtos com estoque baixo (menor ou igual a 3)
    final alerts = products.where((p) => (p['quantity'] as int) <= 3).length;
    // Conta quantas movimentações são do tipo entrada e saída
    final entradas = movements.where((m) => m['type'] == 'entrada').length;
    final saidas = movements.where((m) => m['type'] == 'saida').length;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F7FA),
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Início', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 28)),
            Text('Painel', style: TextStyle(color: Colors.grey, fontSize: 16)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black), 
          onPressed: () => _nav('/alerts')) // Abre notificações
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => setState(() {}), // Atualiza ao puxar a tela para baixo
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // GRID: Mostra os 4 cards de estatísticas (Estoque, Alertas, Entradas, Saídas)
              GridView.count(
                shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2, crossAxisSpacing: 16, mainAxisSpacing: 16, childAspectRatio: 1.4,
                children: [
                  _buildStatCard(totalStock.toString(), 'Estoque', icon: Icons.inventory, onTap: () => _nav('/products')),
                  _buildStatCard(alerts.toString(), 'Alertas', icon: Icons.warning, textColor: Colors.red, onTap: () => _nav('/alerts')),
                  _buildStatCard(entradas.toString(), 'Entradas', icon: Icons.arrow_downward, onTap: () => _nav('/movement')),
                  _buildStatCard(saidas.toString(), 'Saídas', icon: Icons.arrow_upward, onTap: () => _nav('/movement')),
                ],
              ),
              const SizedBox(height: 20),

              // BOTÃO DE SIMULAÇÃO: Executa a saída fake de um item
              GestureDetector(
                onTap: _simularSaida,
                child: Container(
                  width: double.infinity, padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.red[50], borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.redAccent.withOpacity(0.3))),
                  child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Icon(Icons.remove_circle_outline, color: Colors.redAccent),
                    SizedBox(width: 10),
                    Text("SIMULAR SAÍDA RÁPIDA", style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
                  ]),
                ),
              ),

              const SizedBox(height: 24),
              const Text('Atividade Recente', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              // LISTA DE ATIVIDADES: Mostra as últimas 5 movimentações
              if (movements.isEmpty) const Center(child: Text('Nenhuma movimentação ainda'))
              else Column(children: movements.reversed.take(5).map((m) => _buildActivityItem(m)).toList()),
            ],
          ),
        ),
      ),
      // BOTÃO FLUTUANTE: Abre a tela de cadastro de novo produto
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _nav('/add'),
        backgroundColor: const Color(0xFF3B71CA),
        shape: const CircleBorder(),
        child: const Icon(Icons.add, size: 30, color: Colors.white),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  // --- FUNÇÕES DE APOIO ---

  // Navega para uma rota e atualiza a Home quando o usuário volta
  void _nav(String route) => Navigator.pushNamed(context, route).then((_) => setState(() {}));

  // Lógica do botão vermelho: retira 1 unidade do 1º produto da lista
  void _simularSaida() {
    if (MemoryStore.products.isNotEmpty) {
      final item = MemoryStore.products[0];
      setState(() => MemoryStore.updateQuantity(item['name'], 1, 'saida'));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Saída: -1 de ${item['name']}"), backgroundColor: Colors.redAccent));
    }
  }

  // Desenha cada card quadrado do topo (GridView)
  Widget _buildStatCard(String val, String lab, {Color textColor = Colors.black, IconData? icon, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)]),
        padding: const EdgeInsets.all(12),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          if (icon != null) Icon(icon, size: 20, color: Colors.grey),
          Text(val, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: textColor)),
          Text(lab, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
        ]),
      ),
    );
  }

  // Desenha cada linha da lista de "Atividade Recente"
  Widget _buildActivityItem(Map m) {
    final isE = m['type'] == 'entrada';
    final color = isE ? const Color(0xFF3B71CA) : Colors.red;
    return Container(
      margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Row(children: [
        Icon(isE ? Icons.arrow_downward : Icons.arrow_upward, color: color),
        const SizedBox(width: 16),
        Expanded(child: Text('${m['name']} ×${m['quantity']}', style: const TextStyle(fontWeight: FontWeight.bold))),
        Text(isE ? 'Entrada' : 'Saída', style: TextStyle(color: color, fontSize: 12)),
      ]),
    );
  }

  // Barra de navegação inferior (BottomNav)
  Widget _buildBottomNav() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(), notchMargin: 8,
      child: SizedBox(height: 60, child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
        _buildNavItem(Icons.home, 'Início', true, '/'),
        _buildNavItem(Icons.search, 'Buscar', false, '/products'),
        const SizedBox(width: 40),
        _buildNavItem(Icons.notifications_outlined, 'Alertas', false, '/alerts'),
        _buildNavItem(Icons.person_outline, 'Perfil', false, '/profile'),
      ])),
    );
  }

  // Cada item (ícone + texto) da barra inferior
  Widget _buildNavItem(IconData icon, String label, bool active, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: active ? const Color(0xFF3B71CA) : Colors.grey),
        Text(label, style: TextStyle(color: active ? const Color(0xFF3B71CA) : Colors.grey, fontSize: 10)),
      ]),
    );
  }
}