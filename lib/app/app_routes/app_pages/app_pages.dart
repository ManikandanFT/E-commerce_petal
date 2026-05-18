import 'package:get/get.dart';
import '../app_routes/app_routes.dart';

// Import Views and Bindings
import '../../app_modules/app_authentication/login/login_binding.dart';
import '../../app_modules/app_authentication/login/login_view.dart';
import '../../app_modules/app_authentication/register/register_binding.dart';
import '../../app_modules/app_authentication/register/register_view.dart';
import '../../app_modules/app_home/home_binding.dart';
import '../../app_modules/app_home/home_view.dart';
import '../../app_modules/app_payment/checkout/checkout_binding.dart';
import '../../app_modules/app_payment/checkout/checkout_view.dart';
import '../../app_modules/app_payment/payment/payment_binding.dart';
import '../../app_modules/app_payment/payment/payment_view.dart';
import '../../app_modules/app_payment/payment_success/payment_success_view.dart';
import '../../app_modules/app_orders/order_list/order_list_binding.dart';
import '../../app_modules/app_orders/order_list/order_list_view.dart';
import '../../app_modules/app_orders/order_tracking/order_tracking_binding.dart';
import '../../app_modules/app_orders/order_tracking/order_tracking_view.dart';

class AppPages {

  static final routes = [
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.checkout,
      page: () => const CheckoutView(),
      binding: CheckoutBinding(),
    ),
    GetPage(
      name: AppRoutes.payment,
      page: () => const PaymentView(),
      binding: PaymentBinding(),
    ),
    GetPage(
      name: AppRoutes.paymentSuccess,
      page: () => const PaymentSuccessView(),
    ),
    GetPage(
      name: AppRoutes.orderList,
      page: () => const OrderListView(),
      binding: OrderListBinding(),
    ),
    GetPage(
      name: AppRoutes.orderTracking,
      page: () => const OrderTrackingView(),
      binding: OrderTrackingBinding(),
    ),
  ];
}
