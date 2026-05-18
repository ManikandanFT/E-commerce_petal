import 'package:get/get.dart';
import 'package:task_app_petals/app/app_routes/app_routes/app_routes.dart';

class HomeController extends GetxController {
  final currentIndex = 0.obs;

  void changePage(int index) {
    currentIndex.value = index;
  }
}
