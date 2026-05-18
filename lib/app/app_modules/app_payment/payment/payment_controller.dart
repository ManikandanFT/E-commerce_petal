import 'package:get/get.dart';
import 'dart:math';
import 'package:task_app_petals/app/app_modules/app_cart/cart_controller.dart';
import 'package:task_app_petals/app/app_repositories/local/order_local_repository.dart';
import 'package:task_app_petals/app/app_repositories/model/order_model.dart';
import 'package:task_app_petals/app/app_routes/app_routes/app_routes.dart';

class PaymentController extends GetxController {
  final isLoading = false.obs;
  
  Future<void> processDummyPayment() async {
    isLoading.value = true;
    
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));
    
    final cartController = Get.find<CartController>();
    final orderRepo = OrderLocalRepository();
    
    // Generate random order ID
    final random = Random();
    final orderId = '${random.nextInt(9000) + 1000}';
    
    // Create new order
    final newOrder = OrderModel(
      orderId: orderId,
      date: '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
      items: cartController.cartItems.toList(),
      totalAmount: cartController.totalPrice,
      status: 'PENDING',
      createdAt: DateTime.now(),
    );
    
    // Save order locally
    await orderRepo.addOrder(newOrder);
    
    // Clear cart (removed await because it's void)
    cartController.clearCart();
    
    isLoading.value = false;
    
    // Navigate to order tracking
    Get.offAllNamed(AppRoutes.home); // Go home to clear stack
    Get.toNamed(AppRoutes.orderTracking, arguments: newOrder.orderId);
  }
}
