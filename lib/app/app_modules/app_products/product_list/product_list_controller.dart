import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:task_app_petals/app/app_repositories/model/product_model.dart';
import 'package:task_app_petals/app/app_repositories/network/product_repository.dart';
import 'package:task_app_petals/app/app_modules/app_cart/cart_controller.dart';
import 'package:task_app_petals/app/app_repositories/model/cart_item_model.dart';

class ProductListController extends GetxController {
  final ProductRepository _repository = Get.find<ProductRepository>();
  
  final products = <ProductModel>[].obs;
  final isLoading = false.obs;
  final isLoadingMore = false.obs;
  final searchQuery = ''.obs;

  List<ProductModel> get filteredProducts {
    if (searchQuery.value.isEmpty) {
      return products;
    }
    return products
        .where((p) => p.title.toLowerCase().contains(searchQuery.value.toLowerCase()))
        .toList();
  }
  
  int _currentPage = 1;
  final int _limit = 10;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  Future<void> fetchProducts() async {
    try {
      isLoading.value = true;
      _currentPage = 1;
      final data = await _repository.getProducts(limit: _limit, page: _currentPage);
      products.assignAll(data);
    } catch (e) {
      Get.snackbar('Oops!', 'Something went wrong while loading products. Please check your connection.');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchMoreProducts() async {
    try {
      isLoadingMore.value = true;
      _currentPage++;
      final data = await _repository.getProducts(limit: _limit, page: _currentPage);
      products.assignAll(data);
    } catch (e) {
      Get.snackbar('Oops!', 'Failed to load more products. Please try again.');
    } finally {
      isLoadingMore.value = false;
    }
  }

  void addToCart(ProductModel product) {
    final cartController = Get.find<CartController>();
    cartController.addToCart(CartItemModel.fromProduct(product));
    Fluttertoast.showToast(
      msg: '${product.title} added to cart 🛒',
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
      backgroundColor: Colors.black87,
      textColor: Colors.white,
      fontSize: 14.0,
    );
  }



}
