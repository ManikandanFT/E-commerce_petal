import 'package:hive_flutter/hive_flutter.dart';
import '../model/order_model.dart';

class OrderLocalRepository {
  static const String _boxName = 'orderBox';

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(OrderModelAdapter());
    }
    await Hive.openBox<OrderModel>(_boxName);
  }

  Box<OrderModel> get _box => Hive.box<OrderModel>(_boxName);

  List<OrderModel> getOrders() {
    return _box.values.toList().reversed.toList(); // Newest first
  }

  Future<void> addOrder(OrderModel order) async {
    await _box.add(order);
  }

  Future<void> updateOrderStatus(OrderModel order, String newStatus) async {
    order.status = newStatus;
    await order.save();
  }

  Future<void> clearOrders() async {
    await _box.clear();
  }
}
