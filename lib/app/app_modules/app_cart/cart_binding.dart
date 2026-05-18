import 'package:get/get.dart';
import 'cart_controller.dart';
import '../../app_repositories/local/cart_local_repository.dart';

class CartBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CartLocalRepository>(() => CartLocalRepository());
    Get.lazyPut<CartController>(() => CartController());
  }
}
