import 'package:flutter/material.dart';

// Creamos clase Gasto que usaremos como widget y su constructor
class Gasto {
  String titulo;
  double cantidad;
  String fecha;
  int id;

  Gasto({
    required this.titulo,
    required this.cantidad,
    required this.fecha,
    required this.id,
  });

  Map<String, dynamic> toJson() {
    return {'id': id, 'titulo': titulo, 'cantidad': cantidad, 'fecha': fecha};
  }

  // Convierte JSON -> Tarea
  factory Gasto.fromJson(Map<String, dynamic> json) {
    return Gasto(
      id: json['id'],
      titulo: json['titulo'],
      cantidad: (json['cantidad'] as num).toDouble(),
      fecha: json['fecha'],
    );
  }
}
