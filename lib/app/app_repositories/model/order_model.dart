import 'package:hive_flutter/hive_flutter.dart';
import 'cart_item_model.dart';

part 'order_model.g.dart';

@HiveType(typeId: 1)
class OrderModel extends HiveObject {
  @HiveField(0)
  final String orderId;

  @HiveField(1)
  final String date;

  @HiveField(2)
  final List<CartItemModel> items;

  @HiveField(3)
  final double totalAmount;

  @HiveField(4)
  String status;

  @HiveField(5)
  final String trackingNumber;

  @HiveField(6)
  final DateTime? createdAt;

  OrderModel({
    required this.orderId,
    required this.date,
    required this.items,
    required this.totalAmount,
    required this.status,
    this.trackingNumber = 'IK287368838', // Dummy default based on design
    this.createdAt,
  });
}
