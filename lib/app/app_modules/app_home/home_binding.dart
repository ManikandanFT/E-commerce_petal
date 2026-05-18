import 'package:get/get.dart';
import 'home_controller.dart';
import '../app_products/product_list/product_list_controller.dart';
import '../app_cart/cart_controller.dart';
import '../app_profile/profile_controller.dart';
import '../../app_repositories/local/cart_local_repository.dart';
import '../../app_repositories/network/product_repository.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<CartLocalRepository>(() => CartLocalRepository());
    Get.lazyPut<ProductRepository>(() => ProductRepository());
    
    Get.lazyPut<ProductListController>(() => ProductListController());
    Get.lazyPut<CartController>(() => CartController());
    Get.lazyPut<ProfileController>(() => ProfileController());
  }
}
