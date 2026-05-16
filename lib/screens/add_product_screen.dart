import 'package:flutter/material.dart';
import '../data/memory_store.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final nameCont = TextEditingController();
  final qtyCont = TextEditingController();
  final serialCont = TextEditingController();
  final palletCont = TextEditingController();
  
  Map<String, dynamic>? productToEdit;
  Color selectedColor = Colors.blueGrey;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Verifica se recebemos um produto para editar via argumentos
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args != null && args is Map<String, dynamic>) {
      productToEdit = args;
      nameCont.text = args['name'] ?? '';
      qtyCont.text = args['quantity']?.toString() ?? '';
      selectedColor = args['color'] ?? Colors.blueGrey;
    }
  }

  void _save() {
    if (nameCont.text.isEmpty) return;

    if (productToEdit != null) {
      // MODO EDIÇÃO: Atualiza o item na memória
      productToEdit!['name'] = nameCont.text;
      productToEdit!['quantity'] = int.tryParse(qtyCont.text) ?? 0;
      productToEdit!['color'] = selectedColor;
    } else {
      // MODO NOVO: Adiciona no MemoryStore (incluindo a cor para a foto)
      MemoryStore.products.add({
        'name': nameCont.text,
        'quantity': int.tryParse(qtyCont.text) ?? 0,
        'color': selectedColor,
      });
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    bool isEdit = productToEdit != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: Text(isEdit ? 'Editar Produto' : 'Novo Produto'),
        backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Simulação de Adicionar Foto (Troca a cor ao clicar)
            GestureDetector(
              onTap: () {
                setState(() => selectedColor = Colors.primaries[DateTime.now().millisecond % Colors.primaries.length]);
              },
              child: Container(
                height: 100, width: 100,
                decoration: BoxDecoration(color: selectedColor, borderRadius: BorderRadius.circular(20)),
                child: const Icon(Icons.add_a_photo, color: Colors.white, size: 30),
              ),
            ),
            const SizedBox(height: 25),
            
            _input("Nome do Produto", nameCont, Icons.shopping_bag),
            Row(children: [
              Expanded(child: _input("Qtd", qtyCont, Icons.numbers, type: TextInputType.number)),
              const SizedBox(width: 10),
              Expanded(child: _input("Nº Série", serialCont, Icons.qr_code)),
            ]),
            _input("Número do Pallet", palletCont, Icons.grid_view),

            const SizedBox(height: 30),
            
            SizedBox(
              width: double.infinity, height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3B71CA),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                ),
                onPressed: _save,
                child: Text(isEdit ? 'SALVAR ALTERAÇÕES' : 'CADASTRAR', 
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(String label, TextEditingController cont, IconData icon, {TextInputType type = TextInputType.text}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: TextField(
        controller: cont,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label, 
          prefixIcon: Icon(icon, color: const Color(0xFF3B71CA)), 
          border: InputBorder.none
        ),
      ),
    );
  }
}