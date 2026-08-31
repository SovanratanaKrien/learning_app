import 'package:flutter/material.dart';

// --- Data Model ---
class Product {
  final String title;
  final String description;
  final int price;
  final String imageUrl;
  final Map<String, Color> addons;

  Product({
    required this.title,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.addons,
  });
}

// --- Main Screen ---
class MultiProductScreen extends StatelessWidget {
  MultiProductScreen({super.key});

  final Color backgroundColor = const Color(0xFFB5D0C0);
  final Color primaryDarkGreen = const Color(0xFF275949);

  // Mock list of multiple products
  final List<Product> products = [
    Product(
      title: 'Berry Bliss Latte',
      description:
          'A smooth espresso shaken with mixed berry syrup and oat milk, finished with a hint of mint — our most-requested afternoon pick-me-up.',
      price: 14,
      imageUrl:
          'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
      addons: {
        'oat milk': const Color(0xFFE2EFE7),
        'caramel drizzle': const Color(0xFFFCE9D8),
        'honey': const Color(0xFFF3E7F2),
        'mint leaf': const Color(0xFFE2EFE7),
      },
    ),
    Product(
      title: 'Matcha Cloud Frappe',
      description:
          'Premium ceremonial grade matcha blended with ice, milk, and vanilla bean, topped with a fluffy sweet cream cloud.',
      price: 16,
      imageUrl:
          'https://images.unsplash.com/photo-1515823662972-da6a2e4d3002?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
      addons: {
        'almond milk': const Color(0xFFFCE9D8),
        'vanilla syrup': const Color(0xFFF3E7F2),
        'extra cream': const Color(0xFFE2EFE7),
      },
    ),
    // Product(
    //   title: 'Caramel Macchiato',
    //   description:
    //       'Freshly steamed milk with vanilla-flavored syrup marked with espresso and topped with a caramel drizzle.',
    //   price: 12,
    //   imageUrl:
    //       'https://images.unsplash.com/photo-1485808191679-5f86510681a2?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
    //   addons: {
    //     'soy milk': const Color(0xFFE2EFE7),
    //     'extra espresso': const Color(0xFFFCE9D8),
    //   },
    // ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Menu',
          style: TextStyle(
            color: primaryDarkGreen,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.62, // Adjust to fit image + text properly
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductCard(product: products[index]);
        },
      ),
    );
  }
}

// --- Reusable Card Component ---
class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      clipBehavior:
          Clip.antiAlias, // Clips the image to match the rounded corners
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image + Heart Icon overlay
          Stack(
            children: [
              Image.network(
                product.imageUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 10,
                right: 10,
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.redAccent,
                    size: 16,
                  ),
                ),
              ),
            ],
          ),

          // Content section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    product.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueGrey.shade700,
                    ),
                  ),
                  const SizedBox(height: 6),

                  // Mock Calories Row
                  Row(
                    children: [
                      const Icon(Icons.local_fire_department,
                          size: 12, color: Colors.deepOrange),
                      const SizedBox(width: 4),
                      Text(
                        '450 cal',
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Description
                  Text(
                    product.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                      height: 1.3,
                    ),
                  ),
                  const Spacer(),

                  // Bottom Row: Price & Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$ ${product.price}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Colors.blueGrey.shade400,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          // Handle order action
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF7CB342), // Light green
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 0),
                          minimumSize: const Size(0, 32),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        child: const Text(
                          'Order',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
