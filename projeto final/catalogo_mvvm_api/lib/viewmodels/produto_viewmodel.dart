import 'package:flutter/material.dart';
import '../models/produto.dart';
import '../services/produto_service.dart';

class ProdutoViewModel extends ChangeNotifier {
  final ProdutoService _service = ProdutoService();

  List<Produto> _produtos = [];
  bool _isLoading = false;
  String? _erro;

  List<Produto> get produtos => List.unmodifiable(_produtos);
  bool get isLoading => _isLoading;
  String? get erro => _erro;

  int get totalProdutos => _produtos.length;
  double get valorTotalEstoque =>
      _produtos.fold(0.0, (soma, item) => soma + item.preco);

  Future<void> carregarProdutos() async {
    _isLoading = true;
    _erro = null;
    notifyListeners();

    try {
      _produtos = await _service.buscarProdutos();
    } catch (e) {
      _erro = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> adicionarProduto(String nome, double preco, String categoria) async {
    _isLoading = true;
    notifyListeners();

    try {
      final novo = Produto(nome: nome, preco: preco, categoria: categoria);
      final criado = await _service.criarProduto(novo);
      _produtos.add(criado);
    } catch (e) {
      _erro = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> editarProduto(Produto produtoAtualizado) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _service.atualizarProduto(produtoAtualizado);
      final index = _produtos.indexWhere((p) => p.id == produtoAtualizado.id);
      if (index != -1) {
        _produtos[index] = produtoAtualizado;
      }
    } catch (e) {
      _erro = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> removerProduto(String id) async {
    try {
      await _service.deletarProduto(id);
      _produtos.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      _erro = e.toString();
      notifyListeners();
    }
  }
}