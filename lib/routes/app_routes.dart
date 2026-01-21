import 'package:get/get.dart';
import '../pages/home_page.dart';
import '../pages/add_product_page.dart';

class AppRoutes {
  static const home = '/';
  static const addProduct = '/add-product';

  static final routes = [
    GetPage(name: home, page: () => HomePage()),
    GetPage(name: addProduct, page: () => AddProductPage()),
  ];
}
