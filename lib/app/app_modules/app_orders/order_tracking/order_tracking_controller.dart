import 'package:get/get.dart';
import '../../../app_repositories/local/order_local_repository.dart';
import '../../../app_repositories/model/order_model.dart';
import '../../../app_routes/app_routes/app_routes.dart';

class OrderTrackingController extends GetxController {
  final OrderLocalRepository _repo = OrderLocalRepository();
  final order = Rxn<OrderModel>();

  @override
  void onInit() {
    super.onInit();
    final orderId = Get.arguments as String?;
    if (orderId != null) {
      _loadOrder(orderId);
    }
  }

  void _loadOrder(String id) {
    final orders = _repo.getOrders();
    try {
      order.value = orders.firstWhere((element) => element.orderId == id);
    } catch (e) {
      Get.snackbar('Error', 'Order not found');
    }
  }

  void returnHome() {
    Get.offAllNamed(AppRoutes.home);
  }
}
