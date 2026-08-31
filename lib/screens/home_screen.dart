import 'package:flutter/material.dart';
import '../components/food_item_card.dart';
import '../core/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundLight,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     Row(
                //       children: [
                //         const CircleAvatar(
                //           radius: 24,
                //           backgroundColor: AppTheme.primaryGreen,
                //           child:
                //               Text('RK', style: TextStyle(color: Colors.white)),
                //         ),
                //         const SizedBox(width: 12),
                //         Column(
                //           crossAxisAlignment: CrossAxisAlignment.start,
                //           children: [
                //             const Text(
                //               "Ratana's Kitchen",
                //               style: TextStyle(
                //                 fontSize: 18,
                //                 fontWeight: FontWeight.bold,
                //               ),
                //             ),
                //             Container(
                //               padding: const EdgeInsets.symmetric(
                //                   horizontal: 8, vertical: 2),
                //               decoration: BoxDecoration(
                //                 color: Colors.white,
                //                 borderRadius: BorderRadius.circular(8),
                //                 border: Border.all(color: Colors.grey[300]!),
                //               ),
                //               child: const Text(
                //                 'Cookstro',
                //                 style: TextStyle(
                //                     fontSize: 10, color: AppTheme.textLight),
                //               ),
                //             ),
                //           ],
                //         ),
                //       ],
                //     ),
                //     Stack(
                //       children: [
                //         Container(
                //           padding: const EdgeInsets.all(8),
                //           decoration: const BoxDecoration(
                //             color: Colors.white,
                //             shape: BoxShape.circle,
                //           ),
                //           child: const Icon(Icons.notifications_none,
                //               color: AppTheme.textDark),
                //         ),
                //         Positioned(
                //           right: 8,
                //           top: 8,
                //           child: Container(
                //             width: 8,
                //             height: 8,
                //             decoration: const BoxDecoration(
                //               color: AppTheme.highlightRed,
                //               shape: BoxShape.circle,
                //             ),
                //           ),
                //         ),
                //       ],
                //     ),
                //   ],
                // ),
                const SizedBox(height: 30),

                // Orders Section
                // _buildSectionHeader('Orders', 'Go to Orders'),
                // const SizedBox(height: 16),
                // SizedBox(
                //   height: 110,
                //   child: ListView(
                //     scrollDirection: Axis.horizontal,
                //     children: const [
                //       OrderCard(
                //         orderNumber: '34621',
                //         time: 'Mon 11:00 am - 11:15 am',
                //         isDelivery: false,
                //         imageUrls: [
                //           'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=100&q=80',
                //           'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=100&q=80',
                //           'https://images.unsplash.com/photo-1572448862527-d3c904757de6?auto=format&fit=crop&w=100&q=80',
                //         ],
                //       ),
                //       OrderCard(
                //         orderNumber: '34622',
                //         time: 'Mon 11:00 am - 11:15 am',
                //         isDelivery: true,
                //         imageUrls: [
                //           'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=100&q=80',
                //           'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=100&q=80',
                //           'https://images.unsplash.com/photo-1572448862527-d3c904757de6?auto=format&fit=crop&w=100&q=80',
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
                // const SizedBox(height: 30),

                // Inventory Section
                // _buildSectionHeader('Inventory', 'Go to Inventory'),
                const SizedBox(height: 16),
                SizedBox(
                  height: 280,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: const [
                      FoodItemCard(
                        title: 'Classic Burger',
                        imageUrl:
                            'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=300&q=80',
                        calories: '450 cal',
                        description:
                            'Homemade beef cutlet with signature sauce',
                        price: '\$ 8.99',
                        quantity: '',
                        isFavorite: true,
                      ),
                      FoodItemCard(
                        title: 'Meat Grill',
                        imageUrl:
                            'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=300&q=80',
                        calories: '450 cal',
                        description:
                            'Homemade beef cutlet with signature sauce',
                        price: '\$ 14.59',
                        quantity: '',
                      ),
                      FoodItemCard(
                        title: 'Appetizer',
                        imageUrl:
                            'https://images.unsplash.com/photo-1572448862527-d3c904757de6?auto=format&fit=crop&w=300&q=80',
                        calories: '450 cal',
                        description:
                            'Homemade beef cutlet with signature sauce',
                        price: '\$ 14',
                        quantity: '23',
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // // Menu Section
                // _buildSectionHeader('Menu', 'Go to Menu'),
                // const SizedBox(height: 80), // Space for bottom nav
              ],
            ),
          ),
        ),
      ),
      // Floating Action Button embedded in bottom nav area
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   backgroundColor: AppTheme.primaryGreen,
      //   child: const Icon(Icons.receipt_long, color: Colors.white),
      //   elevation: 4,
      //   shape: const CircleBorder(),
      // ),
      // bottomNavigationBar: const CustomBottomNav(),
    );
  }

  Widget _buildSectionHeader(String title, String action) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: AppTheme.primaryGreen,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
