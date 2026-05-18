import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'app/app_routes/app_routes/app_routes.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'firebase_options.dart';
import 'my_app.dart';
import 'app/app_repositories/local/cart_local_repository.dart';
import 'app/app_repositories/local/order_local_repository.dart';
import 'app/app_repositories/local/product_local_repository.dart';
import 'app/app_repositories/firebase/fcm_repository.dart';

// Top-level function for background messaging
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  debugPrint("Handling a background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    
    // Initialize Push Notifications
    final fcmRepo = Get.put(FCMRepository(), permanent: true);
    await fcmRepo.init();
  } catch (e) {
    debugPrint('Firebase initialization failed: $e');
  }

  // Initialize Hive
  await Hive.initFlutter();

  // Initialize Local Repository (Hive Boxes & Adapters)
  final cartRepo = CartLocalRepository();
  await cartRepo.init();
  
  final orderRepo = OrderLocalRepository();
  await orderRepo.init();

  final productRepo = ProductLocalRepository();
  await productRepo.init();

  String initialRoute = AppRoutes.login;
  if (FirebaseAuth.instance.currentUser != null) {
    initialRoute = AppRoutes.home;
  }

  runApp(MyApp(initialRoute: initialRoute));
}
