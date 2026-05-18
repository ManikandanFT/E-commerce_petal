import 'package:hive_flutter/hive_flutter.dart';
import '../model/cart_item_model.dart';

class CartLocalRepository {
  static const String _boxName = 'cartBox';

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(CartItemModelAdapter());
    }
    await Hive.openBox<CartItemModel>(_boxName);
  }

  Box<CartItemModel> get _box => Hive.box<CartItemModel>(_boxName);

  List<CartItemModel> getCartItems() {
    return _box.values.toList();
  }

  Future<void> addToCart(CartItemModel item) async {
    final existingItemIndex = _box.values.toList().indexWhere((element) => element.id == item.id);
    
    if (existingItemIndex >= 0) {
      final existingItem = _box.getAt(existingItemIndex)!;
      existingItem.quantity += 1;
      await existingItem.save();
    } else {
      await _box.add(item);
    }
  }

  Future<void> removeFromCart(CartItemModel item) async {
    await item.delete();
  }

  Future<void> updateQuantity(CartItemModel item, int newQuantity) async {
    if (newQuantity > 0) {
      item.quantity = newQuantity;
      await item.save();
    } else {
      await item.delete();
    }
  }

  Future<void> clearCart() async {
    await _box.clear();
  }
}
