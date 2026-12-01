import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/produto.dart';

class ProdutoService {
  final String baseUrl = 'https://catalogo-produtos-api-default-rtdb.firebaseio.com';

  // READ 
  Future<List<Produto>> buscarProdutos() async {
    final response = await http.get(Uri.parse('$baseUrl/produtos.json'));

    if (response.statusCode == 200) {
      if (response.body == 'null') return [];

      final Map<String, dynamic> dados = jsonDecode(response.body);
      final List<Produto> lista = [];

      dados.forEach((id, valor) {
        lista.add(Produto.fromJson(id, valor as Map<String, dynamic>));
      });
      return lista;
    } else {
      throw Exception('Erro ao buscar produtos (Status: ${response.statusCode})');
    }
  }

  // CREATE 
  Future<Produto> criarProduto(Produto produto) async {
    final response = await http.post(
      Uri.parse('$baseUrl/produtos.json'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(produto.toJson()),
    );

    if (response.statusCode == 200) {
      final Map<String, dynamic> data = jsonDecode(response.body);
      return Produto(
        id: data['name'], 
        nome: produto.nome,
        preco: produto.preco,
        categoria: produto.categoria,
      );
    } else {
      throw Exception('Falha ao cadastrar produto.');
    }
  }

  // UPDATE
  Future<void> atualizarProduto(Produto produto) async {
    final response = await http.put(
      Uri.parse('$baseUrl/produtos/${produto.id}.json'),
      headers: {'Content-Type': 'application/json; charset=UTF-8'},
      body: jsonEncode(produto.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception('Falha ao atualizar produto.');
    }
  }

  // DELETE (DELETE)
  Future<void> deletarProduto(String id) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/produtos/$id.json'),
    );

    if (response.statusCode != 200) {
      throw Exception('Falha ao excluir produto.');
    }
  }
}