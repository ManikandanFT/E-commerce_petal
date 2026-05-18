import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'home_controller.dart';
import '../app_products/product_list/product_list_view.dart';
import '../app_cart/cart_view.dart';
import '../app_profile/profile_view.dart';
import '../../app_widgets/cart_badge_widget.dart';
import '../app_cart/cart_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        switch (controller.currentIndex.value) {
          case 0:
            return const ProductListView();
          case 1:
            return const CartView();
          case 2:
            return const ProfileView();
          default:
            return const ProductListView();
        }
      }),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changePage,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.grey,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Obx(() {
                final cartController = Get.find<CartController>();
                return CartBadgeWidget(
                  count: cartController.cartItems.length,
                  child: const Icon(Icons.shopping_bag_outlined),
                );
              }),
              activeIcon: Obx(() {
                final cartController = Get.find<CartController>();
                return CartBadgeWidget(
                  count: cartController.cartItems.length,
                  child: const Icon(Icons.shopping_bag),
                );
              }),
              label: 'Cart',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
