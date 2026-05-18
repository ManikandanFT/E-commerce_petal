import 'package:get/get.dart';
import 'product_list_controller.dart';
import '../../../app_repositories/network/product_repository.dart';

class ProductListBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductRepository>(() => ProductRepository());
    Get.lazyPut<ProductListController>(() => ProductListController());
  }
}
