import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/produto.dart';
import '../viewmodels/produto_viewmodel.dart';
import '../viewmodels/tema_viewmodel.dart';
import 'produto_form_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _abaAtual = 0;

  @override
  Widget build(BuildContext context) {
    final telas = [
      const _AbaCatalogo(),
      const _AbaResumo(),
      const _AbaAjustes(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Produtos'),
        actions: [
          if (_abaAtual == 0)
            IconButton(
              icon: const Icon(Icons.refresh),
              onPressed: () => context.read<ProdutoViewModel>().carregarProdutos(),
            ),
        ],
      ),
      body: telas[_abaAtual],
      floatingActionButton: _abaAtual == 0
          ? FloatingActionButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ProdutoFormPage()),
                );
              },
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _abaAtual,
        onTap: (index) => setState(() => _abaAtual = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Catálogo'),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Resumo'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Ajustes'),
        ],
      ),
    );
  }
}

// ABA 1: Lista Dinâmica com CRUD
class _AbaCatalogo extends StatelessWidget {
  const _AbaCatalogo();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProdutoViewModel>();

    if (viewModel.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (viewModel.erro != null) {
      return Center(child: Text('Erro: ${viewModel.erro}'));
    }

    if (viewModel.produtos.isEmpty) {
      return const Center(child: Text('Nenhum produto cadastrado.'));
    }

    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemCount: viewModel.produtos.length,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) {
        final Produto produto = viewModel.produtos[index];

        return Dismissible(
          key: ValueKey(produto.id),
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) {
            context.read<ProdutoViewModel>().removerProduto(produto.id!);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${produto.nome} removido')),
            );
          },
          child: Card(
            child: ListTile(
              leading: Icon(produto.icone, size: 32, color: Colors.indigo),
              title: Text(produto.nome, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${produto.categoria} • R\$ ${produto.preco.toStringAsFixed(2)}'),
              trailing: IconButton(
                icon: const Icon(Icons.edit, color: Colors.blue),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProdutoFormPage(produto: produto),
                    ),
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}

// ABA 2: Resumo 
class _AbaResumo extends StatelessWidget {
  const _AbaResumo();

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<ProdutoViewModel>();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            child: ListTile(
              leading: const Icon(Icons.inventory_2, size: 40, color: Colors.indigo),
              title: const Text('Total de Produtos'),
              subtitle: Text(
                '${viewModel.totalProdutos} itens',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.attach_money, size: 40, color: Colors.green),
              title: const Text('Valor Total em Estoque'),
              subtitle: Text(
                'R\$ ${viewModel.valorTotalEstoque.toStringAsFixed(2)}',
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ABA 3: Ajustes 
class _AbaAjustes extends StatelessWidget {
  const _AbaAjustes();

  @override
  Widget build(BuildContext context) {
    final temaViewModel = context.watch<TemaViewModel>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        SwitchListTile(
          title: const Text('Modo Escuro'),
          subtitle: const Text('Preferência salva localmente no dispositivo'),
          value: temaViewModel.isDarkMode,
          onChanged: (valor) => context.read<TemaViewModel>().alternarTema(valor),
        ),
      ],
    );
  }
}