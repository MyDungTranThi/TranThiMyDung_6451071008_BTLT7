
import '../data/models/product.dart';
import '../data/services/api_services.dart';

class ProductController {
  Future<Product> getProduct() {
    return ApiService.fetchProduct();
  }
}