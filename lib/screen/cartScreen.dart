import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practiceday1/controller/product_controller.dart';

class CartScreen extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());
  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "CART",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 50, 91, 203),
      ),
      body: Obx(() {
        final favorites = controller.cartList;

        if (favorites.isEmpty) {
          return Center(child: Text("No items in cart yet"));
        }

        return ListView.builder(
          itemCount: favorites.length,
          itemBuilder: (context, index) {
            final product = favorites[index];

            return ListTile(
              leading: Image.network(product.thumbnail ?? ""),
              title: Text(product.title ?? ""),
              subtitle: Text("₹ ${product.price}"),
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  controller.removeFromCart(product);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
