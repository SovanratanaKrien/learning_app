import 'package:flutter/material.dart';
import '../core/theme.dart';

class OrderCard extends StatelessWidget {
  final String orderNumber;
  final String time;
  final List<String> imageUrls;
  final bool isDelivery;

  const OrderCard({
    Key? key,
    required this.orderNumber,
    required this.time,
    required this.imageUrls,
    this.isDelivery = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '№ $orderNumber',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Icon(
                isDelivery ? Icons.room_service : Icons.access_time_filled,
                color: AppTheme.primaryGreen,
                size: 16,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            time,
            style: const TextStyle(
              color: AppTheme.textLight,
              fontSize: 11,
            ),
          ),
          const Spacer(),
          Row(
            children: imageUrls.take(3).map((url) {
              return Padding(
                padding: const EdgeInsets.only(right: 4.0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    url,
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
