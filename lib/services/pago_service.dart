import 'package:cloud_firestore/cloud_firestore.dart';

class PagoService {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  Future<void> guardarPagoFirebase({
    required String producto,
    required double total,
    required String titular,
    required String tarjeta,
    required String estado,
  }) async {
    try {
      await db.collection('pagos_simulados').add({
        'producto': producto,
        'total': total,
        'titular': titular,
        // Tomamos los últimos 4 para que en tu consola de Firestore se vea como una app real
        'ultimos4': tarjeta.length >= 4 ? tarjeta.substring(tarjeta.length - 4) : tarjeta,
        'estado': estado,
        'fecha': FieldValue.serverTimestamp(),
      });
      
    } catch (e) {
      (e);
    }
  }
}