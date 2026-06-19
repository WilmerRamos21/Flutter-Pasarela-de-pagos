import 'package:flutter/material.dart';
import '../services/firebase_service.dart';
import '../screens/formulario_pago_page.dart';
import '../models/product_model.dart';

Future<void> main() async {
  // Sigue siendo obligatorio aquí para asegurar los canales nativos de Flutter
  WidgetsFlutterBinding.ensureInitialized();

  // Llamamos a nuestro servicio centralizado
  await FirebaseService.initialize();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // En tu main.dart dentro del MaterialApp:
      home: FormularioPagoPage(productoSeleccionado: productos[0]), // Cargará audífonos por defecto
    );
  }
}