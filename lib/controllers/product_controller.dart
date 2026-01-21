import 'package:get/get.dart';
import '../models/product_model.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;

  void addProduct(Product product) {
    products.add(product);
  }
}
