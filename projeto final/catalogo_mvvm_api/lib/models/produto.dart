import 'package:flutter/material.dart';

class Produto {
  final String? id;
  final String nome;
  final double preco;
  final String categoria;

  const Produto({
    this.id,
    required this.nome,
    required this.preco,
    required this.categoria,
  });

  factory Produto.fromJson(String id, Map<String, dynamic> json) {
    return Produto(
      id: id,
      nome: json['nome'] as String,
      preco: (json['preco'] as num).toDouble(),
      categoria: json['categoria'] as String? ?? 'Outros',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nome': nome,
      'preco': preco,
      'categoria': categoria,
    };
  }

  IconData get icone {
    switch (categoria) {
      case 'Eletrônicos':
        return Icons.devices;
      case 'Acessórios':
        return Icons.watch;
      case 'Informática':
        return Icons.laptop_mac;
      default:
        return Icons.shopping_bag;
    }
  }
}