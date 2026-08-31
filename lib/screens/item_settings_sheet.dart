import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../components/meal_schedule_card.dart';

class ItemSettingsSheet extends StatefulWidget {
  const ItemSettingsSheet({Key? key}) : super(key: key);

  @override
  State<ItemSettingsSheet> createState() => _ItemSettingsSheetState();
}

class _ItemSettingsSheetState extends State<ItemSettingsSheet> {
  int quantity = 25;
  List<String> selectedMeals = ['Breakfast', 'Lunch', 'Supper'];

  void _toggleMeal(String meal) {
    setState(() {
      if (selectedMeals.contains(meal)) {
        selectedMeals.remove(meal);
      } else {
        selectedMeals.add(meal);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: AppTheme.backgroundLight,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          // Drag Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12, bottom: 20),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      'Item Settings',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Mini Item Card
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?auto=format&fit=crop&w=150&q=80',
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 4,
                              right: 4,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: const [
                                    Text('39', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                                    SizedBox(width: 2),
                                    Icon(Icons.favorite, color: AppTheme.highlightRed, size: 12),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Classic Burger',
                                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: const [
                                  Icon(Icons.local_fire_department, color: AppTheme.highlightRed, size: 12),
                                  SizedBox(width: 4),
                                  Text('749 kcal', style: TextStyle(color: AppTheme.textLight, fontSize: 12)),
                                ],
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'Homemade beef cutlet with signature sauce with...',
                                style: TextStyle(color: AppTheme.textLight, fontSize: 10),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    '\$ 14',
                                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                  ),
                                  Row(
                                    children: [
                                      Icon(Icons.eco, color: AppTheme.highlightRed, size: 12),
                                      Icon(Icons.eco, color: Colors.grey[300], size: 12),
                                      Icon(Icons.eco, color: Colors.grey[300], size: 12),
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // Order by date
                  const Center(
                    child: Text(
                      'Order by date',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Date and Quantity
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text(
                            'Monday, Sep 03',
                            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryGreen,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Icon(Icons.check, color: Colors.white, size: 16),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            GestureDetector(
                              onTap: () {
                                if (quantity > 0) setState(() => quantity--);
                              },
                              child: const Text('-', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(width: 16),
                            Text(
                              '$quantity',
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 16),
                            GestureDetector(
                              onTap: () {
                                setState(() => quantity++);
                              },
                              child: const Text('+', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  
                  // Meals List
                  MealScheduleCard(
                    title: 'Breakfast',
                    timeRange: '7 am - 11 am',
                    imageUrl: 'https://images.unsplash.com/photo-1533089860892-a7c6f0a88666?auto=format&fit=crop&w=100&q=80',
                    isSelected: selectedMeals.contains('Breakfast'),
                    onTap: () => _toggleMeal('Breakfast'),
                  ),
                  MealScheduleCard(
                    title: 'Lunch',
                    timeRange: '11 am - 4 pm',
                    imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?auto=format&fit=crop&w=100&q=80',
                    isSelected: selectedMeals.contains('Lunch'),
                    onTap: () => _toggleMeal('Lunch'),
                  ),
                  MealScheduleCard(
                    title: 'Supper',
                    timeRange: '4 pm - 7 pm',
                    imageUrl: 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?auto=format&fit=crop&w=100&q=80',
                    isSelected: selectedMeals.contains('Supper'),
                    onTap: () => _toggleMeal('Supper'),
                  ),
                  MealScheduleCard(
                    title: 'Dinner',
                    timeRange: '7 pm - 10 pm',
                    imageUrl: 'https://images.unsplash.com/photo-1514326640560-7d063ef2aed5?auto=format&fit=crop&w=100&q=80',
                    isSelected: selectedMeals.contains('Dinner'),
                    onTap: () => _toggleMeal('Dinner'),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
