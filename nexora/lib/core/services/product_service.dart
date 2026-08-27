import '../models/product_model.dart';
import 'demo_data_service.dart';

class ProductService {
  static final List<ProductModel> _products = List.from(DemoDataService.products);

  static List<ProductModel> getAllProducts() => List.unmodifiable(_products);

  static List<ProductModel> getArtisanProducts(String artisanId) =>
      _products.where((p) => p.artisanId == artisanId).toList();

  static ProductModel? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  static Future<ProductModel> addProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _products.insert(0, product);
    return product;
  }

  static Future<bool> deleteProduct(String id) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _products.removeWhere((p) => p.id == id);
    return true;
  }

  static Future<ProductModel> updateProduct(ProductModel product) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _products.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      _products[index] = product;
    }
    return product;
  }
}
