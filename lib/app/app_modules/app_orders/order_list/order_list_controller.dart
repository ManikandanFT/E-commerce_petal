import 'package:get/get.dart';
import '../../../app_repositories/local/order_local_repository.dart';
import '../../../app_repositories/model/order_model.dart';
import '../../../app_routes/app_routes/app_routes.dart';

class OrderListController extends GetxController {
  final OrderLocalRepository _repo = OrderLocalRepository();
  final orders = <OrderModel>[].obs;
  final currentTab = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadOrders();
  }

  void loadOrders() {
    final allOrders = _repo.getOrders();
    bool updated = false;

    // Automatically mark PENDING orders > 2 minutes as DELIVERED
    for (var order in allOrders) {
      if (order.status.toUpperCase() == 'PENDING' && order.createdAt != null) {
        if (DateTime.now().difference(order.createdAt!) > const Duration(minutes: 2)) {
          order.status = 'DELIVERED';
          order.save(); // Save to Hive
          updated = true;
        }
      }
    }
    
    // Assign to observable list
    orders.assignAll(allOrders);
  }

  void cancelOrder(OrderModel order) async {
    await _repo.updateOrderStatus(order, 'CANCELLED');
    loadOrders(); // Refresh the list
  }

  void changeTab(int index) {
    currentTab.value = index;
  }

  List<OrderModel> get filteredOrders {
    if (currentTab.value == 0) {
      return orders.where((o) => o.status.toUpperCase() == 'PENDING' || o.status.toUpperCase() == 'PLACED').toList();
    } else if (currentTab.value == 1) {
      return orders.where((o) => o.status.toUpperCase() == 'DELIVERED').toList();
    } else {
      return orders.where((o) => o.status.toUpperCase() == 'CANCELLED').toList();
    }
  }

  void goToOrderDetails(String orderId) {
    Get.toNamed(AppRoutes.orderTracking, arguments: orderId);
  }
}
