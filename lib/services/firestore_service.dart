import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:tienda/models/order_model.dart';
import 'package:tienda/models/product_model.dart';
import 'package:uuid/uuid.dart';

class FirestoreService {
  // Incializar firestore
  final db = FirebaseFirestore.instance;

  // Crear la operación de escritura que crea la orden
  Future<void> createOrder(
    List<ProductModel> products,
    double delivery,
    double total,
    String name,
    String email,
    String direccion,
    String ciudad,
    int metodoPago
  ) async {
    final data = {
      'id': Uuid().v1(),
      'user_id': FirebaseAuth.instance.currentUser!.uid,
      'products': products
          .map(
            (product) => {
              "id": product.id,
              "name": product.name,
              "description": product.description,
              "price": product.price,
              "image": product.image,
              "currency": product.currency,
              "currency_symbol": product.currencySymbol,
            },
          )
          .toList(),
      'delivery_info': {
        'name': name,
        'email': email,
        'direccion': direccion,
        'ciudad': ciudad,
        'metodo_pago': metodoPago,
        },
      'delivery': delivery,
      'total': total,
      'created_at': DateTime.now().toIso8601String(),
    };
    db.collection("orders").add(data);
  }

  // Crear la operación de lectura que lee mis ordenes
  Future<List<OrderModel>> obtenerOrdenes() async {
    // await db.collection("users").get().
    final data = await db.collection("orders").get();
    return data.docs.map((e){
      return OrderModel.fromJson(e.data());
    }).toList();
  }
}
