import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'checkout_controller.dart';
import '../../app_cart/cart_controller.dart';

class CheckoutView extends GetView<CheckoutController> {
  const CheckoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final cartController = Get.find<CartController>();
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Check out', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Stepper Mock
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.location_on, color: Colors.black),
                const SizedBox(width: 8),
                Text('· · · ·', style: TextStyle(color: Colors.grey.shade400)),
                const SizedBox(width: 8),
                Icon(Icons.credit_card, color: Colors.grey.shade400),
                const SizedBox(width: 8),
                Text('· · · ·', style: TextStyle(color: Colors.grey.shade400)),
                const SizedBox(width: 8),
                Icon(Icons.check_circle, color: Colors.grey.shade400),
              ],
            ),
            const SizedBox(height: 32),
            Text('STEP 1', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            const SizedBox(height: 4),
            Text('Shipping', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            
            const TextField(
              decoration: InputDecoration(labelText: 'First name *'),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(labelText: 'Last name *'),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(labelText: 'Street name *'),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(labelText: 'City *'),
            ),
            
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: controller.continueToPayment,
              child: const Text('Continue to payment'),
            ),
          ],
        ),
      ),
    );
  }
}
