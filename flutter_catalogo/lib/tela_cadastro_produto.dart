import 'package:flutter/material.dart';
import 'produto.dart';

class TelaCadastroProduto extends StatefulWidget {
  const TelaCadastroProduto({super.key});

  @override
  State<TelaCadastroProduto> createState() => _TelaCadastroProdutoState();
}

class _TelaCadastroProdutoState extends State<TelaCadastroProduto> {
  final _chaveFormulario = GlobalKey<FormState>();

  final _controladorNome = TextEditingController();
  final _controladorPreco = TextEditingController();
  
  IconData _iconeSelecionado = Icons.shopping_bag;

  @override
  void dispose() {
    _controladorNome.dispose();
    _controladorPreco.dispose();
    super.dispose();
  }

  void _salvarProduto() {
    if (_chaveFormulario.currentState!.validate()) {
      final nome = _controladorNome.text.trim();
      final textoPreco = _controladorPreco.text.trim().replaceAll(',', '.');
      final precoConvertido = double.parse(textoPreco);

      final produto = Produto(
        nome: nome,
        preco: precoConvertido,
        icone: _iconeSelecionado,
      );
      
      Navigator.pop(context, produto);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cadastrar Produto"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _chaveFormulario,
          child: Column(
            children: [
              TextFormField(
                controller: _controladorNome,
                decoration: const InputDecoration(
                  labelText: "Nome do produto",
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'A informação do nome é obrigatória.';}
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _controladorPreco,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: "Preço (ex: 1234.56)",
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'A informação do preço é obrigatória.';
                  }
                  final textoPreco = value.trim().replaceAll(',', '.');
                  final precoConvertido = double.tryParse(textoPreco);
                  if (precoConvertido == null || precoConvertido <= 0) {
                    return 'Informe um valor numérico maior que zero.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              DropdownButton<IconData>(
                value: _iconeSelecionado,
                isExpanded: true,
                items: const [
                  DropdownMenuItem(value: Icons.shopping_bag, child: Text("Sacola")),
                  DropdownMenuItem(value: Icons.phone_iphone, child: Text("Smartphone")),
                  DropdownMenuItem(value: Icons.laptop_mac, child: Text("Notebook")),
                  DropdownMenuItem(value: Icons.watch, child: Text("Relógio")),
                ],
                onChanged: (value) {
                  setState(() {
                    _iconeSelecionado = value ?? Icons.shopping_bag;
                  });
                },
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _salvarProduto,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                child: const Text("Salvar", style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}