import 'package:firebase_core/firebase_core.dart';
// Asegúrate de corregir la ruta de importación de tus opciones si es necesario
import '../../firebase_options.dart'; 

class FirebaseService {
  // Un método estático que se encarga de la configuración inicial
  static Future<void> initialize() async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    
    // Si más adelante usas Firebase App Check, Analytics o Cloud Messaging,
    // puedes inicializarlos de forma segura aquí dentro.
  }
}