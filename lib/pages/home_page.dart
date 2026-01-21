import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  final ProductController controller =
      Get.put(ProductController()); 

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  title: const Text('Daftar Mobil'),
  backgroundColor: const Color.fromARGB(255, 124, 90, 143),
),

      body: Container(
  decoration: const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color.fromARGB(255, 239, 216, 255),
        Color.fromARGB(255, 190, 118, 216),
      ],
    ),
  ),
  child: Obx(() {
    return controller.products.isEmpty
        ? const Center(
            child: Text(
              'Belum ada produk',
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          )
        : ListView.builder(
            itemCount: controller.products.length,
            itemBuilder: (context, index) {
              return ProductCard(
                product: controller.products[index],
              );
            },
          );
  }),
),

      floatingActionButton: FloatingActionButton(
  backgroundColor: const Color.fromARGB(255, 243, 225, 255),
  onPressed: () {
    Get.toNamed(AppRoutes.addProduct);
  },
  child: const Icon(Icons.add),
),
    );
  }
}
