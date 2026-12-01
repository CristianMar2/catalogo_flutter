import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TemaViewModel extends ChangeNotifier {
  static const _chaveTema = 'modoEscuro';
  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  TemaViewModel() {
    _carregarTema();
  }

  Future<void> _carregarTema() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool(_chaveTema) ?? false;
    notifyListeners();
  }

  Future<void> alternarTema(bool valor) async {
    _isDarkMode = valor;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_chaveTema, valor);
    notifyListeners();
  }
}