import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:practiceday1/controller/product_controller.dart';
import 'package:practiceday1/screen/product_screen.dart';

class Favourite extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());
  Favourite({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Favourite",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color.fromARGB(255, 50, 91, 203),
      ),
      body: Obx(() {
        final favorites = controller.favoriteList;

        if (favorites.isEmpty) {
          return Center(child: Text("No favorites yet"));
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
                  controller.removeFromFavorite(product);
                },
              ),
            );
          },
        );
      }),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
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
          if (index == 0) {
            Get.off(() => ProductScreen());
          }
        },
      ),
    );
  }
}
