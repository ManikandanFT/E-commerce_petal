import 'package:hive_flutter/hive_flutter.dart';
import '../model/product_model.dart';

class ProductLocalRepository {
  static const String boxName = 'productBox';
  
  Box<ProductModel> get _box => Hive.box<ProductModel>(boxName);

  Future<void> init() async {
    if (!Hive.isAdapterRegistered(2)) { // typeId 2
      Hive.registerAdapter(ProductModelAdapter());
    }
    await Hive.openBox<ProductModel>(boxName);
  }

  List<ProductModel> getProducts() {
    return _box.values.toList();
  }

  Future<void> saveProducts(List<ProductModel> products) async {
    await _box.clear(); // Clear old cache
    await _box.addAll(products); // Save fresh data
  }
}
