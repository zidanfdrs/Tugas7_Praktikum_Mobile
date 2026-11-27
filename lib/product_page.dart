import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tugas7/card_model.dart';
import 'package:tugas7/card_page.dart';

class ProductPage extends StatelessWidget {
  ProductPage({super.key});

  final products = [
    Product(
      'Sarung Tangan Touring - setengah jari',
      'https://img.lazcdn.com/g/p/61b75cf2ccb8f52448569b89c0ec65d1.jpg_720x720q80.jpg',
    ),
    Product(
      'Helm Slim Head',
      'https://down-id.img.susercontent.com/file/id-11134207-82250-mh3naed695vx90',
    ),
    Product(
      'Helm Touring Full Face',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTU0mtTl_yuhFUgoF-qh8O1GQMUFKCMO8AlxsYkkMbxoQ&s=10',
    ),
    Product(
      'Kacamata Touring - Anti Silau',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRvuE7uVJ92adS48ysT2aEAUmfu7VHnLRpLXYPrfc1qew&s',
    ),
    Product(
      'Intercom Helm Bluetooth',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXpLZAsjxnW1uSvxBbOLR0n3I1CHrY4yUsejSDXGMUnhyALPtG1z-atZI&s=10',
    ),
    Product(
      'Jaket Kulit - Touring',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9hJMCe1bk7SAI3Or90ZI9Vd-yJDkkiLI5nNUNgftlfQ&s=10',
    ),
    Product(
      'Celana Levis',
      'https://levi.co.id/cdn/shop/files/levis-mens-555-relaxed-straight-jeans-000lo0004-6-GLO-CL-FV_354x442_crop_center.progressive.jpg?v=1782184770',
    ),
    Product(
      'Phone Holder Motor',
      'https://static.retailworldvn.com/Products/Images/12420/302886/phone-holder-olike-hc2-black-1.jpg',
    ),
    Product(
      'Camera Insta 360',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTqDhXLXO7S4Hnbmaas_6BO0I0GmREl7OKvgAHhV4ALrw&s=10',
    ),
    Product(
      'Camera Gopro',
      'https://dorangadgetcom.b-cdn.net/wp-content/uploads/2026/07/GoPro-Mission-1-Pro-Mockup-1-400x400.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F2),
      appBar: AppBar(
        title: const Text(
          'Daftar Produk BIKERSPACE',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.blue.shade700,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          Consumer<CartModel>(
            builder: (context, cart, child) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Badge(
                  label: Text('${cart.totalItems}'),
                  isLabelVisible: cart.totalItems > 0,
                  backgroundColor: const Color(0xFFFFB74D),
                  textColor: const Color(0xFF263328),
                  child: IconButton(
                    tooltip: 'Keranjang Saya',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CartPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.shopping_cart_outlined),
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Produk pilihan',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF263328),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'Temukan marchandise untuk kebutuhan touringmu',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  itemCount: products.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final product = products[index];

                    return Card(
                      margin: EdgeInsets.zero,
                      color: Colors.white,
                      elevation: 1,
                      shadowColor: const Color(0x1A1B5E20),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: const BorderSide(color: Color(0xFFE8EEE6)),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(
                            product.gambar,
                            fit: BoxFit.cover,
                            width: 82,
                            height: 72,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                width: 82,
                                height: 72,
                                color: const Color(0xFFE5F1E3),
                                alignment: Alignment.center,
                                child: const Icon(
                                  Icons.image_not_supported_outlined,
                                  color: Color(0xFF718071),
                                ),
                              );
                            },
                          ),
                        ),
                        title: Text(
                          product.nama,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF263328),
                          ),
                        ),
                        trailing: IconButton.filled(
                          tooltip: 'Tambah ke keranjang',
                          onPressed: () {
                            Provider.of<CartModel>(
                              context,
                              listen: false,
                            ).add(product);
                          },
                          style: IconButton.styleFrom(
                            backgroundColor: const Color(0xFFE5F1E3),
                            foregroundColor: const Color(0xFF2E7D42),
                          ),
                          icon: const Icon(Icons.add_shopping_cart),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
