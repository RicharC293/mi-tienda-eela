import 'package:flutter/material.dart';
import 'package:tienda/services/firestore_service.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Ordenes")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: .start,
          crossAxisAlignment: .start,
          children: [
            Text("Mis pedidos", style: TextStyle(fontSize: 34)),
            Text("Revisa y gestiona el historial de tus compras"),

            FutureBuilder(
              future: FirestoreService().obtenerOrdenes(),
              builder: (context, snapshot) {
                // 1. controlar el error
                if (snapshot.hasError) {
                  return Text("Ha ocurrido un error");
                }
                // 2. controlar si hay datos
                if (!snapshot.hasData) {
                  return Text("No existen datos");
                }

                // 3. Mostrar la data
                final data = snapshot.data ?? [];
                return Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: data.length,
                    itemBuilder: (context, index) {
                      final order = data[index];
                      return Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Column(
                            crossAxisAlignment: .start,
                            children: [
                              Text("ID: ${order.id}"),
                              Text("Realizado el ${order.createdAt.toIso8601String()}"),
                              Divider(),
                              Row(
                                children: [
                                  Expanded(child: Text("Total")),
                                  Text("\$${order.total.toStringAsFixed(2)}"),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
