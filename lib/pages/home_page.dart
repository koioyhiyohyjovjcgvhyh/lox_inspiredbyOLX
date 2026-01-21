import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/product_controller.dart';
import '../widgets/product_card.dart';
import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  final ProductController controller = Get.put(ProductController());

  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Background bersih
      appBar: AppBar(
        title: const Text('LOX PREMIUM', style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1)),
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none)),
          const SizedBox(width: 10),
        ],
      ),
      body: Obx(() {
        if (controller.products.isEmpty) {
          return const Center(child: Text("Empty Catalog", style: TextStyle(color: Colors.grey)));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(20),
          itemCount: controller.products.length,
          itemBuilder: (context, index) {
            final item = controller.products[index];
            return ProductCard(
              product: item,
              onEdit: () => Get.toNamed(AppRoutes.saveProduct, arguments: item),
              onDelete: () => _confirmDelete(item.id, item.name),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.black,
        onPressed: () => Get.toNamed(AppRoutes.saveProduct),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  void _confirmDelete(String id, String name) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text("Hapus Unit?", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("Unit $name akan dihapus permanen dari sistem."),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: TextButton(onPressed: () => Get.back(), child: const Text("BATAL"))),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () {
                      controller.deleteProduct(id);
                      Get.back();
                    },
                    child: const Text("HAPUS", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}