// lib/screens/formulario_pago_page.dart
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_pasarela_pagos/models/product_model.dart'; // Importa tus productos
import 'package:flutter_pasarela_pagos/services/pago_service.dart'; // Importa tu servicio de Firebase

class FormularioPagoPage extends StatefulWidget {
  final Producto productoSeleccionado; // Pasamos el producto que se va a pagar

  const FormularioPagoPage({super.key, required this.productoSeleccionado});

  @override
  State<FormularioPagoPage> createState() => _FormularioPagoPageState();
}

class _FormularioPagoPageState extends State<FormularioPagoPage> {
  // 1. Aquí van las llaves y controladores que te dio la guía
  final formKey = GlobalKey<FormState>();
  final titularCtrl = TextEditingController();
  final tarjetaCtrl = TextEditingController();
  final expiracionCtrl = TextEditingController();
  final cvvCtrl = TextEditingController();

  // Instanciamos el servicio de Firebase para usarlo en el botón
  final _pagoService = PagoService();

  // 2. Aquí va la función para simular el resultado de la guía
  String simularPago() {
    final aprobado = Random().nextBool();
    return aprobado ? 'APROBADO' : 'RECHAZADO';
  }

  @override
  void dispose() {
    // Buenas prácticas: limpiar controladores cuando se destruye la pantalla
    titularCtrl.dispose();
    tarjetaCtrl.dispose();
    expiracionCtrl.dispose();
    cvvCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pasarela de Pagos (Simulado)')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey, // Asignamos la llave global al formulario
          child: ListView(
            children: [
              // Info del producto a pagar
              Card(
                child: ListTile(
                  title: Text(widget.productoSeleccionado.nombre),
                  trailing: Text('\$${widget.productoSeleccionado.precio}'),
                ),
              ),
              const SizedBox(height: 20),

              // Campo Titular
              TextFormField(
                controller: titularCtrl,
                decoration: const InputDecoration(labelText: 'Nombre del Titular'),
                validator: (v) => v == null || v.isEmpty ? 'Campo obligatorio' : null,
              ),

              // Campo Tarjeta (El que te dio tu guía)
              TextFormField(
                controller: tarjetaCtrl,
                decoration: const InputDecoration(labelText: 'Número de tarjeta'),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) return 'Campo obligatorio';
                  if (value.length < 16) return 'Debe tener al menos 16 dígitos';
                  return null;
                },
              ),
              
              // Campos cortos (Expiración y CVV)
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: expiracionCtrl,
                      decoration: const InputDecoration(labelText: 'MM/AA'),
                      validator: (v) => v == null || v.isEmpty ? 'Obligatorio' : null,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: TextFormField(
                      controller: cvvCtrl,
                      decoration: const InputDecoration(labelText: 'CVV'),
                      keyboardType: TextInputType.number,
                      validator: (v) => v == null || v.isEmpty ? 'Obligatorio' : null,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // 3. El Botón Final de la guía conectado a tu Firebase
              ElevatedButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;

                  // Ejecutamos la simulación aleatoria
                  final estado = simularPago();

                  // GUARDAMOS EN FIREBASE REAL (Usando los datos del formulario)
                  await _pagoService.guardarPagoFirebase(
                    producto: widget.productoSeleccionado.nombre,
                    total: widget.productoSeleccionado.precio,
                    titular: titularCtrl.text,
                    tarjeta: tarjetaCtrl.text,
                    estado: estado,
                  );

                  // Navegamos a la pantalla de resultados (Asegúrate de tener creada tu ResultadoPage)
                  if (context.mounted) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ResultadoPage(estado: estado),
                      ),
                    );
                  }
                },
                child: const Text('Pagar ahora'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// Pantalla temporal de resultado para que no te dé error el botón mientras la creas bien
class ResultadoPage extends StatelessWidget {
  final String estado;
  const ResultadoPage({super.key, required this.estado});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('El pago fue: $estado', style: const TextStyle(fontSize: 24)),
      ),
    );
  }
}