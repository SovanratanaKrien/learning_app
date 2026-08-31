import 'package:flutter/material.dart';

class ProductCardScreen extends StatelessWidget {
  const ProductCardScreen({super.key});

  // Defining the main colors used in the design
  final Color backgroundColor = const Color(0xFFB5D0C0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: const Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.0),
          child: ProductCard(),
        ),
      ),
    );
  }
}

// --- Separated Card Component ---
class ProductCard extends StatelessWidget {
  const ProductCard({super.key});

  final Color primaryDarkGreen = const Color(0xFF275949);
  final Color textDark = const Color(0xFF2D2D2D);
  final Color textLight = const Color(0xFF6B6B6B);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Heart Icon
          Align(
            alignment: Alignment.topRight,
            child: Icon(
              Icons.favorite_border,
              color: primaryDarkGreen,
              size: 28,
            ),
          ),
          const SizedBox(height: 12),

          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(16.0),
            child: Image.network(
              'https://images.unsplash.com/photo-1497935586351-b67a49e012bf?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 20),

          // Title
          Text(
            'Berry Bliss Latte',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: textDark,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),

          // Description
          Text(
            'A smooth espresso shaken with mixed berry syrup and oat milk, finished with a hint of mint — our most-requested afternoon pick-me-up.',
            style: TextStyle(
              fontSize: 12.5,
              color: textLight,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),

          // Add-ons Section
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            runSpacing: 8,
            children: [
              const Text(
                'Can be added:',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              _buildAddonChip('oat milk', const Color(0xFFE2EFE7)),
              _buildAddonChip('caramel drizzle', const Color(0xFFFCE9D8)),
              _buildAddonChip('honey', const Color(0xFFF3E7F2)),
              _buildAddonChip('mint leaf', const Color(0xFFE2EFE7)),
            ],
          ),
          const SizedBox(height: 32),

          // Bottom Row: Price and Order Button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '\$14',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: textDark,
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  // Handle order action
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryDarkGreen,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Order Now',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(
                      Icons.chevron_right,
                      size: 18,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Helper widget to build the small customized chips
  Widget _buildAddonChip(String label, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
