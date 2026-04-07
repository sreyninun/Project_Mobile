import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';

class OrderConfirmationScreen extends StatefulWidget {
  const OrderConfirmationScreen({Key? key}) : super(key: key);

  @override
  State<OrderConfirmationScreen> createState() =>
      _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // ✅ FIX: Clear cart here so it's guaranteed to be cleared
    // even if CheckoutScreen didn't clear it properly
    CartService.instance.clearCart();

    _animationController = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // ✅ FIX: Get the latest real order instead of hardcoded values
    final latestOrder = OrderService.instance.orders.isNotEmpty
        ? OrderService.instance.orders.last
        : null;

    final estimatedDelivery = latestOrder != null
        ? latestOrder.orderDate.add(const Duration(days: 7))
        : DateTime.now().add(const Duration(days: 7));

    final estimatedDeliveryStr =
        '${estimatedDelivery.day}/${estimatedDelivery.month}/${estimatedDelivery.year}';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 40),

                // Success Animation
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.successColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle_rounded,
                      size: 100,
                      color: AppColors.successColor,
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // Success Message
                Text(
                  'Order Confirmed!',
                  style: Theme.of(context).textTheme.displaySmall,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Thank you for your purchase',
                  style: Theme.of(context).textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // ✅ FIX: Order Details Card with real dynamic data
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        _buildDetailRow(
                          'Order Number',
                          latestOrder != null ? '#${latestOrder.id}' : '-',
                        ),
                        const Divider(color: AppColors.borderColor),
                        _buildDetailRow(
                          'Total Amount',
                          latestOrder != null
                              ? '\$${latestOrder.totalCost.toStringAsFixed(2)}'
                              : '-',
                        ),
                        const Divider(color: AppColors.borderColor),
                        _buildDetailRow(
                          'Estimated Delivery',
                          estimatedDeliveryStr,
                        ),
                        const Divider(color: AppColors.borderColor),
                        _buildDetailRow(
                          'Delivery Address',
                          latestOrder != null
                              ? latestOrder.shippingAddress
                              : '-',
                        ),
                        const Divider(color: AppColors.borderColor),
                        _buildDetailRow(
                          'Payment Method',
                          latestOrder != null
                              ? latestOrder.paymentMethod.toUpperCase()
                              : '-',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 32),

                // What's Next Section
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "What's Next?",
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    _buildNextStep(
                      Icons.email_outlined,
                      'Confirmation Email',
                      'A confirmation email has been sent to your inbox',
                    ),
                    _buildNextStep(
                      Icons.local_shipping_outlined,
                      'Track Your Order',
                      'Get real-time updates on your order status',
                    ),
                    _buildNextStep(
                      Icons.download_outlined,
                      'Download Invoice',
                      'Your invoice is available in your account',
                    ),
                  ],
                ),
                const SizedBox(height: 40),

                // Call to Action Buttons
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed('/orders');
                    },
                    child: const Text('View Order'),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacementNamed('/home');
                    },
                    child: const Text('Continue Shopping'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
              textAlign: TextAlign.right,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextStep(IconData icon, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primaryColor.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: AppColors.primaryColor, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
