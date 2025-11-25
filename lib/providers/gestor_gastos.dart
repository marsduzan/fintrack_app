import 'package:flutter/material.dart';
import 'package:fintrack_app/models/gastos.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class GestorGastos extends ChangeNotifier {
  List<Gasto> _gastosLista = [];

  List<Gasto> get gastos => _gastosLista;

  double total = 0;
  double income = 0;
  double expenses = 0;

  void agregarGasto(Gasto gasto) {
    _gastosLista.insert(0, gasto);

    total += gasto.cantidad;

    if (gasto.cantidad > 0) {
      income += gasto.cantidad;
    } else {
      expenses += gasto.cantidad.abs();
    }

    guardarGastos();
    notifyListeners();
  }

  void eliminarGasto(int id) {
    final gasto = _gastosLista.firstWhere((g) => g.id == id);

    _gastosLista.removeWhere((g) => g.id == id);

    total -= gasto.cantidad;

    if (gasto.cantidad > 0) {
      income -= gasto.cantidad;
    } else {
      expenses -= gasto.cantidad.abs();
    }

    guardarGastos();
    notifyListeners();
  }

  Future<void> guardarGastos() async {
    final prefs = await SharedPreferences.getInstance();

    List<Map<String, dynamic>> data = _gastosLista
        .map((g) => g.toJson())
        .toList();

    String jsonString = jsonEncode(data);

    prefs.setString('gastos', jsonString);
  }

  Future<void> cargarGastos() async {
    final prefs = await SharedPreferences.getInstance();

    String? jsonString = prefs.getString('gastos');

    if (jsonString != null) {
      List decoded = jsonDecode(jsonString);

      _gastosLista = decoded.map((g) => Gasto.fromJson(g)).toList();

      total = 0;
      income = 0;
      expenses = 0;

      for (var g in _gastosLista) {
        total += g.cantidad;
        if (g.cantidad > 0) {
          income += g.cantidad;
        } else {
          expenses += g.cantidad.abs();
        }
      }

      notifyListeners();
    }
  }

  Widget ponIcono(Gasto gasto) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
      margin: const EdgeInsets.only(right: 5),
      child: Icon(
        gasto.cantidad >= 0 ? Icons.arrow_upward : Icons.arrow_downward,
        color: Colors.white,
        size: 15,
      ),
    );
  }
}
