import 'package:get/get.dart';
import 'package:task_app_petals/app/app_repositories/local/cart_local_repository.dart';
import 'package:task_app_petals/app/app_repositories/model/cart_item_model.dart';
import 'package:task_app_petals/app/app_routes/app_routes/app_routes.dart';

class CartController extends GetxController {
  final CartLocalRepository _repository = Get.find<CartLocalRepository>();
  
  final cartItems = <CartItemModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  void loadCart() {
    cartItems.assignAll(_repository.getCartItems());
  }

  void addToCart(CartItemModel item) async {
    await _repository.addToCart(item);
    loadCart();
  }

  void removeFromCart(CartItemModel item) async {
    await _repository.removeFromCart(item);
    loadCart();
  }

  void updateQuantity(CartItemModel item, int newQuantity) async {
    await _repository.updateQuantity(item, newQuantity);
    loadCart();
  }

  void clearCart() async {
    await _repository.clearCart();
    loadCart();
  }

  double get totalPrice {
    return cartItems.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }

  void checkout() {
    if (cartItems.isEmpty) {
      Get.snackbar('Cart Empty', 'Please add items to your cart first.');
      return;
    }
    // Navigate to checkout
    Get.toNamed(AppRoutes.checkout);
  }
}
