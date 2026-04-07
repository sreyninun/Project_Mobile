import 'package:flutter/material.dart';
import '../config/app_colors.dart';
import '../models/order.dart';
import '../services/cart_service.dart';
import '../services/order_service.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _currentStep = 0;
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipController = TextEditingController();
  String _selectedPaymentMethod = 'card';
  String _selectedShipping = 'standard';

  @override
  void dispose() {
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipController.dispose();
    super.dispose();
  }

  // ✅ Shipping cost based on selected method
  double get _shippingCost {
    switch (_selectedShipping) {
      case 'express':
        return 15.00;
      case 'overnight':
        return 30.00;
      default:
        return 0.00;
    }
  }

  // ✅ FIX: Create Order and save to OrderService, then clear cart
  void _placeOrder() {
    final cartItems = CartService.instance.items;

    if (cartItems.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Your cart is empty!')));
      return;
    }

    final shippingAddress =
        '${_addressController.text.trim()}, ${_cityController.text.trim()}, '
        '${_stateController.text.trim()} ${_zipController.text.trim()}';

    final subtotal = cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

    final order = Order(
      id: 'ORD${DateTime.now().millisecondsSinceEpoch}',
      userId: '',
      items: List.from(cartItems),
      shippingCost: _shippingCost,
      taxCost: 0.0,
      discountCost: 0.0,
      totalCost: subtotal + _shippingCost,
      status: 'pending',
      shippingAddress: shippingAddress.trim(),
      paymentMethod: _selectedPaymentMethod,
      orderDate: DateTime.now(),
      trackingNumber: 'TRK${DateTime.now().millisecondsSinceEpoch}',
    );

    // ✅ Save order to OrderService
    OrderService.instance.addOrder(order);

    // ✅ Clear cart after order placed
    CartService.instance.clearCart();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Order placed successfully!')));

    // ✅ FIX: Check mounted before using context inside Future.delayed
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacementNamed('/order-confirmation');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Stepper(
        currentStep: _currentStep,
        onStepContinue: () {
          if (_currentStep < 2) {
            setState(() => _currentStep++);
          } else {
            // ✅ FIX: call _placeOrder() instead of just showing SnackBar
            _placeOrder();
          }
        },
        onStepCancel: () {
          if (_currentStep > 0) {
            setState(() => _currentStep--);
          }
        },
        steps: [
          // Shipping Address Step
          Step(
            title: const Text('Shipping Address'),
            isActive: _currentStep >= 0,
            content: Column(
              children: [
                TextFormField(
                  controller: _addressController,
                  decoration: const InputDecoration(
                    labelText: 'Street Address',
                    hintText: 'Enter your street address',
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _cityController,
                  decoration: const InputDecoration(
                    labelText: 'City',
                    hintText: 'Enter your city',
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _stateController,
                        decoration: const InputDecoration(
                          labelText: 'State',
                          hintText: 'State',
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: TextFormField(
                        controller: _zipController,
                        decoration: const InputDecoration(
                          labelText: 'ZIP Code',
                          hintText: 'ZIP',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Shipping Method Step
          Step(
            title: const Text('Shipping Method'),
            isActive: _currentStep >= 1,
            content: Column(
              children: [
                _buildShippingOption(
                  'standard',
                  'Standard Shipping',
                  'Delivery in 5-7 business days',
                  'Free',
                ),
                _buildShippingOption(
                  'express',
                  'Express Shipping',
                  'Delivery in 2-3 business days',
                  '\$15.00',
                ),
                _buildShippingOption(
                  'overnight',
                  'Overnight Shipping',
                  'Next day delivery',
                  '\$30.00',
                ),
              ],
            ),
          ),

          // Payment Method Step
          Step(
            title: const Text('Payment Method'),
            isActive: _currentStep >= 2,
            content: Column(
              children: [
                _buildPaymentOption(
                  'Credit/Debit Card',
                  Icons.credit_card_rounded,
                  'card',
                ),
                _buildPaymentOption(
                  'Digital Wallet',
                  Icons.account_balance_wallet_rounded,
                  'wallet',
                ),
                _buildPaymentOption(
                  'Bank Transfer',
                  Icons.account_balance_rounded,
                  'bank',
                ),
                const SizedBox(height: 24),
                if (_selectedPaymentMethod == 'card')
                  Column(
                    children: [
                      TextFormField(
                        decoration: const InputDecoration(
                          labelText: 'Card Number',
                          hintText: '1234 5678 9012 3456',
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Expiry Date',
                                hintText: 'MM/YY',
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'CVV',
                                hintText: '123',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildShippingOption(
    String value,
    String title,
    String subtitle,
    String price,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              price,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: _selectedShipping,
              onChanged: (val) {
                if (val != null) setState(() => _selectedShipping = val);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String title, IconData icon, String value) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: Radio<String>(
          value: value,
          groupValue: _selectedPaymentMethod,
          onChanged: (val) {
            if (val != null) setState(() => _selectedPaymentMethod = val);
          },
        ),
      ),
    );
  }
}
