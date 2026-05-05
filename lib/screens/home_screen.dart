import 'package:flutter/material.dart';
import 'package:tienda/screens/cart_screen.dart';
import 'package:tienda/screens/orders_screen.dart';
import 'package:tienda/screens/profile_screen.dart';
import 'package:tienda/services/product_service.dart';
import 'package:tienda/widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Nuestra Tienda"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              final route = MaterialPageRoute(builder: (context) {
                return ProfileScreen();
              },);
              Navigator.push(context, route);
            },
            icon: Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: FutureBuilder(
        future: ProductService().getProducts(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text("Ha ocurrido un error"));
          }
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data ?? [];
          final width = MediaQuery.of(context).size.width;
          final isDesktop = width > 1024;

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(top: 8, bottom: 12),
              child: Column(
                children: [
                  Text("COLECCIÓN 2024", style: TextStyle(letterSpacing: 3.0)),
                  Text(
                    "Diseño atemporal",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 32),
                  ),
                  if (isDesktop)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                      ),
                      itemBuilder: (context, index) {
                        final product = data[index];
                        return ProductCard(product: product);
                      },
                      itemCount: data.length,
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final producto = data[index];
                        return ProductCard(product: producto);
                      },
                      itemCount: data.length,
                    ),
                ],
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.receipt), label: "Ordenes"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
        ],
        onTap: (value) {
          if (value == 1) {
            final route = MaterialPageRoute(
              builder: (context) {
                return OrdersScreen();
              },
            );
            Navigator.push(context, route);
          }
          if(value == 2) {
          final route = MaterialPageRoute(
              builder: (context) {
                return CartScreen();
              },
            );
            Navigator.push(context, route);
          }
        },
      ),
    );
  }
}
