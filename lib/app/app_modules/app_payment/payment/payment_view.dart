import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'payment_controller.dart';
import '../../app_cart/cart_controller.dart';

class PaymentView extends GetView<PaymentController> {
  const PaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cartController = Get.find<CartController>();
    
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
                const Icon(Icons.location_on, color: Colors.grey),
                const SizedBox(width: 8),
                Text('· · · ·', style: TextStyle(color: Colors.grey.shade400)),
                const SizedBox(width: 8),
                const Icon(Icons.credit_card, color: Colors.black),
                const SizedBox(width: 8),
                Text('· · · ·', style: TextStyle(color: Colors.grey.shade400)),
                const SizedBox(width: 8),
                Icon(Icons.check_circle, color: Colors.grey.shade400),
              ],
            ),
            const SizedBox(height: 32),
            Text('STEP 2', style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
            const SizedBox(height: 4),
            Text('Payment', style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            
            // Mock Card Selection
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Choose your card', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                Text('Add new+', style: TextStyle(color: Colors.red.shade400)),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.blue, Colors.lightBlueAccent]),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(24),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Text('VISA', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic)),
                  ),
                  Spacer(),
                  Text('4364  1345  8932  8378', style: TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2)),
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('CARDHOLDER NAME', style: TextStyle(color: Colors.white70, fontSize: 10)),
                          Text('Sunie Pham', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('VALID THRU', style: TextStyle(color: Colors.white70, fontSize: 10)),
                          Text('05/24', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.brightness == Brightness.dark ? Colors.white10 : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.brightness == Brightness.dark ? Colors.white12 : Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Subtotal', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      Text('\$${cartController.totalPrice.toStringAsFixed(2)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            Obx(() => ElevatedButton(
              onPressed: controller.isLoading.value ? null : controller.processDummyPayment,
              child: controller.isLoading.value 
                ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Text('Place my order'),
            )),
          ],
        ),
      ),
    );
  }
}
