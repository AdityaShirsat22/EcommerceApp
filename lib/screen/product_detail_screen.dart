import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practiceday1/controller/product_controller.dart';
import '../models/product_model.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());
  final ProductElement product;

  ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.id.toString()),
        actions: [
          Obx(() {
            return Row(
              children: [
                IconButton(
                  icon: Icon(
                    Icons.favorite,
                    color: controller.favoriteList.contains(product)
                        ? Colors.blue
                        : const Color.fromARGB(255, 149, 144, 144),
                  ),
                  onPressed: () {
                    controller.addToFavorite(product);
                  },
                ),
                IconButton(
                  icon: Icon(
                    Icons.add_shopping_cart,
                    color: controller.cartList.contains(product)
                        ? Colors.blue
                        : const Color.fromARGB(255, 149, 144, 144),
                  ),
                  onPressed: () {
                    controller.addToCart(product);
                  },
                ),
              ],
            );
          }),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              product.thumbnail ?? "",
              height: 300,
              width: double.infinity,
            ),

            SizedBox(height: 20),

            Center(
              child: Text(
                product.title ?? "",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text(
                  "Quantity ${product.stock}",
                  style: TextStyle(fontSize: 16),
                ),
                //SizedBox(width: 40),
                Text(
                  "Price ${product.price}",
                  style: TextStyle(
                    fontSize: 17,
                    color: const Color.fromARGB(255, 3, 158, 9),
                  ),
                ),
                //SizedBox(width: 40),
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.orange),
                    SizedBox(width: 5),
                    Text("${product.rating}", style: TextStyle(fontSize: 17)),
                  ],
                ),
              ],
            ),

            SizedBox(height: 20),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color.fromARGB(208, 207, 207, 207),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Description",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    product.description ?? "",
                    style: TextStyle(
                      fontSize: 15,
                      color: const Color.fromARGB(255, 0, 0, 0),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Product Details",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  detailRow("Category", product.category),
                  detailRow("Shipping", product.shippingInformation),
                  detailRow("Return Policy", product.returnPolicy),
                  detailRow("Warranty", product.warrantyInformation),
                  detailRow("Availability", product.availabilityStatus),
                ],
              ),
            ),
          ],
        ),
      ),
    );
    //       ],
    //     ),
    //   ),
    // );
  }
}

Widget detailRow(String title, String? value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            "$title:",
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        Expanded(flex: 3, child: Text(value ?? "")),
      ],
    ),
  );
}
