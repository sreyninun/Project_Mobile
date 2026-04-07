import 'package:flutter/material.dart';
import '../models/order.dart';
import '../config/app_colors.dart';

class TrackOrderScreen extends StatelessWidget {
  final Order order;

  const TrackOrderScreen({Key? key, required this.order}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Track ${order.id}')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 📦 ORDER INFO
            Text(
              'Tracking Number',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(
              order.trackingNumber,
              style: const TextStyle(
                color: AppColors.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            // 🚚 STATUS TIMELINE
            Text(
              'Order Status',
              style: Theme.of(context).textTheme.titleMedium,
            ),

            const SizedBox(height: 16),

            _buildStep('Order Placed', true),
            _buildStep('Processing', true),
            _buildStep(
              'Shipped',
              order.status == 'shipped' || order.status == 'delivered',
            ),
            _buildStep('Out for Delivery', order.status == 'delivered'),
            _buildStep('Delivered', order.status == 'delivered'),

            const SizedBox(height: 30),

            // 📍 ADDRESS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Delivery Address:'),
                Expanded(
                  child: Text(order.shippingAddress, textAlign: TextAlign.end),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(String title, bool isDone) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              isDone ? Icons.check_circle : Icons.radio_button_unchecked,
              color: isDone ? AppColors.successColor : AppColors.textLight,
            ),
            Container(width: 2, height: 30, color: AppColors.borderColor),
          ],
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            title,
            style: TextStyle(
              fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
