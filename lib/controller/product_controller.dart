import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var productData = Product_model().obs;
  var favoriteList = <ProductElement>[].obs;
  var cartList = <ProductElement>[].obs;
  final Dio dio = Dio();

  @override
  void onInit() {
    fetchProducts();
    super.onInit();
  }

  void fetchProducts() async {
    try {
      final response = await dio.get('https://dummyjson.com/products');
      productData.value = Product_model.fromJson(response.data);
    } catch (e) {
      print("Error: $e");
    }
  }

  void addToFavorite(ProductElement product) {
    if (!favoriteList.contains(product)) {
      favoriteList.add(product);
      Get.snackbar(
        "Success",
        "Product added to favorites",
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 1),
        animationDuration: Duration(milliseconds: 300),
        backgroundColor: const Color.fromARGB(178, 17, 120, 255),
        colorText: Colors.white,
      );
    } else {
      favoriteList.remove(product);
      Get.snackbar(
        "Info",
        "Product removed from favorites",
        snackPosition: SnackPosition.BOTTOM,
        duration: Duration(seconds: 1),
        animationDuration: Duration(milliseconds: 300),
        backgroundColor: const Color.fromARGB(178, 17, 120, 255),
        colorText: Colors.white,
      );
    }
  }

  void removeFromFavorite(ProductElement product) {
    favoriteList.remove(product);
    Get.snackbar(
      "Removed",
      "Product removed from favorites",
      snackPosition: SnackPosition.BOTTOM,
      animationDuration: Duration(milliseconds: 300),
      duration: Duration(seconds: 1),
      backgroundColor: const Color.fromARGB(178, 17, 120, 255),
      colorText: Colors.white,
    );
  }

  void addToCart(ProductElement product) {
    if (!cartList.contains(product)) {
      cartList.add(product);
      Get.snackbar(
        "Success",
        "Product added to cart",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color.fromARGB(178, 17, 120, 255),
        colorText: Colors.white,
        duration: Duration(seconds: 1),
        animationDuration: Duration(milliseconds: 300),
      );
    } else {
      cartList.remove(product);
      Get.snackbar(
        "Info",
        "Removed from cart",
        animationDuration: Duration(milliseconds: 300),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: const Color.fromARGB(178, 17, 120, 255),
        colorText: Colors.white,
        duration: Duration(seconds: 1),
      );
    }
  }

  void removeFromCart(ProductElement product) {
    cartList.remove(product);
    Get.snackbar(
      "Cart",
      "Product removed from cart",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: const Color.fromARGB(178, 17, 120, 255),
      colorText: Colors.white,
      duration: Duration(seconds: 1),
    );
  }
}
