import 'package:get/get.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:task_app_petals/app/app_routes/app_routes/app_routes.dart';
import '../../app_cart/cart_controller.dart';

class CheckoutController extends GetxController {
  
  void continueToPayment() {
    Get.toNamed(AppRoutes.payment);
  }

}
