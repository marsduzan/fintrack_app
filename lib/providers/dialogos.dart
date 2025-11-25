import 'package:flutter/material.dart';
import 'package:fintrack_app/models/gastos.dart';
import 'package:fintrack_app/providers/gestor_gastos.dart';
import 'package:fintrack_app/home_page.dart';

class Dialogos {
  void mostrarDialogo(
    BuildContext context,
    GestorGastos gestorGasto,
    Function refrescarUI,
  ) {
    final _formKey = GlobalKey<FormState>();
    final tituloController = TextEditingController();
    final cantidadController = TextEditingController();
    final fechaController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        // variable local para el Dropdown
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              title: const Text(
                'Nuevo gasto',
                style: TextStyle(color: Colors.black),
              ),
              content: SizedBox(
                width: double.maxFinite,
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: tituloController,
                        style: TextStyle(color: Colors.black),
                        decoration: const InputDecoration(labelText: 'Título'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Por favor ingresa un título';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: cantidadController,
                        keyboardType: TextInputType.number,
                        style: TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          labelText: 'Cantidad',
                        ),
                        validator: (value) {
                          if (value == null || double.tryParse(value) == null) {
                            return 'Ingresa un número válido';
                          }
                          return null;
                        },
                      ),
                      TextFormField(
                        controller: fechaController,
                        style: TextStyle(color: Colors.black),
                        decoration: const InputDecoration(
                          labelText: 'Fecha',
                          suffixIcon: Icon(Icons.calendar_today),
                        ),
                        readOnly: true, // el usuario no escribe directamente
                        onTap: () async {
                          DateTime? fecha = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2100),
                          );
                          if (fecha != null) {
                            fechaController.text =
                                '${fecha.day}/${fecha.month}/${fecha.year}';
                          }
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Selecciona una fecha';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    'Cancelar',
                    style: TextStyle(color: Colors.black),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    final titulo = tituloController.text.trim();
                    final cantidad =
                        double.tryParse(cantidadController.text.trim()) ?? 0;
                    final fecha = fechaController.text.trim();

                    if (_formKey.currentState!.validate()) {
                      final nuevoGasto = Gasto(
                        titulo: titulo,
                        cantidad: cantidad,
                        fecha: fecha.toString(),
                        id: DateTime.now().millisecondsSinceEpoch,
                      );

                      gestorGasto.agregarGasto(nuevoGasto); // añadimos el gasto
                      refrescarUI();
                      Navigator.pop(context);

                      // cerramos el diálogo
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF0E4C92),
                  ),
                  child: const Text(
                    'Guardar',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
