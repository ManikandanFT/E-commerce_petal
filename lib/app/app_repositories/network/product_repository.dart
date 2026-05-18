import '../model/product_model.dart';
import 'api_service.dart';
import '../../app_utils/api_constants/api_constants.dart';
import '../local/product_local_repository.dart';

class ProductRepository {
  final ProductLocalRepository _localRepo = ProductLocalRepository();

  Future<List<ProductModel>> getProducts({int limit = 10, int page = 1}) async {
    try {
      // Try to fetch fresh data from the network
      final response = await ApiService.get('${ApiConstants.products}?limit=${limit * page}');
      
      if (response is List) {
        final products = response.map((e) => ProductModel.fromJson(e)).toList();
        // Cache the fresh data locally
        await _localRepo.saveProducts(products);
        return products;
      }
      return [];
    } catch (e) {
      // If network fails (e.g. offline), fallback to cached data
      final cachedProducts = _localRepo.getProducts();
      if (cachedProducts.isNotEmpty) {
        return cachedProducts;
      }
      // If no cache exists, rethrow the error
      rethrow;
    }
  }
}
