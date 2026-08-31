import 'package:flutter/material.dart';
import '../components/food_item_card.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Inventory',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 0.65,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: const [
                  FoodItemCard(
                    title: 'Classic Burger',
                    imageUrl:
                        'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=300&q=80',
                    calories: '450 cal',
                    description: 'Homemade beef cutlet with signature sauce',
                    price: '\$ 8.99',
                    quantity: '',
                    isFavorite: true,
                  ),
                  FoodItemCard(
                    title: 'Meat Grill',
                    imageUrl:
                        'https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=300&q=80',
                    calories: '450 cal',
                    description: 'Homemade beef cutlet with signature sauce',
                    price: '\$ 14.59',
                    quantity: '',
                  ),
                  FoodItemCard(
                    title: 'Appetizer',
                    imageUrl:
                        'https://images.unsplash.com/photo-1572448862527-d3c904757de6?auto=format&fit=crop&w=300&q=80',
                    calories: '450 cal',
                    description: 'Homemade beef cutlet with signature sauce',
                    price: '\$ 14',
                    quantity: '23',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
