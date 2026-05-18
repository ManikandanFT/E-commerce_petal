import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'product_list_controller.dart';
import '../../../app_widgets/product_card_widget.dart';

class ProductListView extends GetView<ProductListController> {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.sort),
          onPressed: () {},
        ),
        title: const Text('Gemstore', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
        centerTitle: true,
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
              Positioned(
                right: 12,
                top: 14,
                child: Container(
                  width: 8, height: 8,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              )
            ],
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.fetchProducts,
        child: NotificationListener<ScrollNotification>(
          onNotification: (ScrollNotification scrollInfo) {
            if (scrollInfo.metrics.pixels >= scrollInfo.metrics.maxScrollExtent - 200) {
              if (!controller.isLoadingMore.value && !controller.isLoading.value) {
                controller.fetchMoreProducts();
              }
            }
            return false;
          },
          child: CustomScrollView(
            slivers: [
            // Search Bar & Filter
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (val) => controller.searchQuery.value = val,
                        decoration: InputDecoration(
                          hintText: 'Search',
                          hintStyle: TextStyle(color: Colors.grey.shade500),
                          prefixIcon: Icon(Icons.search, color: Colors.grey.shade500),
                          filled: true,
                          fillColor: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 0),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.tune),
                    ),
                  ],
                ),
              ),
            ),
            
            // Banner Section
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                child: Container(
                  height: 160,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1490481651871-ab68de25d43d?q=80&w=2070'), 
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      gradient: LinearGradient(
                        colors: [Colors.black.withOpacity(0.5), Colors.transparent],
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                      )
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(24.0),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'Autumn\nCollection\n2022',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.right,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            
            // Feature Products Header
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Feature Products', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Text('Show all', style: TextStyle(color: Colors.grey.shade500)),
                  ],
                ),
              ),
            ),
            
            // Product Grid
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              sliver: Obx(() {
                if (controller.isLoading.value && controller.products.isEmpty) {
                  return const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator()));
                }
                
                final list = controller.filteredProducts;

                return SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.60,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index >= list.length) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final product = list[index];
                      return ProductCardWidget(
                        imageUrl: product.image,
                        title: product.title,
                        price: product.price,
                        onTap: () {
                          // Navigate to detail
                        },
                        onAddToCart: () => controller.addToCart(product),
                      );
                    },
                    childCount: list.length + (controller.isLoadingMore.value ? 2 : 0),
                  ),
                );
              }),
            ),
            
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    ),
    );
  }
}
