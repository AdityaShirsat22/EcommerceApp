import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practiceday1/screen/cartScreen.dart';
import 'package:practiceday1/screen/favourite.dart';
import 'package:practiceday1/screen/product_detail_screen.dart';
import '../controller/product_controller.dart';

class ProductScreen extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Products",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 50, 91, 203),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () {
              if (controller.cartList.isEmpty) {
                Get.snackbar(
                  "Cart",
                  "Your cart is empty",
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: const Color.fromARGB(178, 17, 120, 255),
                  colorText: Colors.white,
                  duration: Duration(seconds: 1),
                );
              } else {
                Get.to(() => CartScreen());
              }
            },
          ),
        ],
      ),

      body: Obx(() {
        final products = controller.productData.value.products ?? [];

        return GridView.builder(
          padding: EdgeInsets.all(10),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];

            return GestureDetector(
              onTap: () {
                Get.to(() => ProductDetailScreen(product: product));
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          child: Image.network(
                            product.thumbnail ?? "",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Text(
                        product.title ?? "",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "₹ ${product.price}",
                        style: TextStyle(color: Colors.green),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.star, size: 16, color: Colors.orange),
                          SizedBox(width: 3),
                          Text("${product.rating}"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
        ],
        onTap: (index) {
          if (index == 1) {
            Get.off(() => Favourite());
          }
        },
      ),
    );
  }
}
