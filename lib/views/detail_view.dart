import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/detail_controller.dart';

class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Produk'),
        backgroundColor: const Color(0xFF050505),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        final show = controller.show.value;
        if (show == null) {
          return const Center(child: Text('Data tidak ditemukan'));
        }

        return Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Hero image
                      ClipRRect(
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          color: Colors.white,
                          width: double.infinity,
                          height: 320,
                          padding: const EdgeInsets.all(24),
                          child: show.imageUrl.isEmpty
                              ? Container(color: Colors.grey.shade800)
                              : CachedNetworkImage(
                                  imageUrl: show.imageUrl,
                                  fit: BoxFit.contain,
                                  placeholder: (context, url) => const Center(child: CircularProgressIndicator()),
                                  errorWidget: (context, url, error) => const Center(child: Icon(Icons.broken_image)),
                                ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Nama produk
                      Text(show.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),

                      // Harga
                      Text(
                        '\$${show.price.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF4CAF50)),
                      ),
                      const SizedBox(height: 10),

                      // Rating & review count
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text(
                            show.rating > 0 ? show.rating.toString() : '-',
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(${show.ratingCount} reviews)',
                            style: TextStyle(fontSize: 14, color: Colors.grey.shade400),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),

                      // Kategori
                      Chip(
                        label: Text(show.category.capitalizeFirst ?? show.category),
                        backgroundColor: const Color(0xFF1E1E1E),
                        side: BorderSide.none,
                      ),
                      const SizedBox(height: 16),

                      // Deskripsi
                      const Text('Deskripsi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text(
                        show.summary.isEmpty ? 'Tidak ada deskripsi.' : show.summary,
                        style: TextStyle(fontSize: 14, height: 1.6, color: Colors.grey.shade300),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),

            // Sticky bottom button bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF0B0B0B),
                border: Border(top: BorderSide(color: Color(0xFF222222))),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: Obx(() => ElevatedButton.icon(
                        onPressed: controller.toggleFavorite,
                        icon: Icon(controller.isFavorite.value ? Icons.favorite : Icons.favorite_border),
                        label: Text(controller.isFavorite.value ? 'Hapus Keranjang' : 'Masukkan Keranjang'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: controller.isFavorite.value ? Colors.grey.shade800 : const Color(0xFFE74C3C),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 50),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                      )),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
