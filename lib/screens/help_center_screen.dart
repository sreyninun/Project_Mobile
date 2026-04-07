import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class HelpCenterScreen extends StatefulWidget {
  const HelpCenterScreen({Key? key}) : super(key: key);

  @override
  State<HelpCenterScreen> createState() => _HelpCenterScreenState();
}

class _HelpCenterScreenState extends State<HelpCenterScreen> {
  final faqs = [
    {
      'question': 'How do I place an order?',
      'answer':
          'To place an order, simply browse products, add them to your cart, and proceed to checkout. Fill in your shipping and payment information to complete your purchase.',
    },
    {
      'question': 'What is the return policy?',
      'answer':
          'We offer a 30-day return policy for all items. Products must be in original condition with all packaging and tags intact.',
    },
    {
      'question': 'How long does shipping take?',
      'answer':
          'Standard shipping takes 5-7 business days. Express shipping takes 2-3 business days. Overnight shipping is available for next-day delivery.',
    },
    {
      'question': 'Is there a minimum order amount?',
      'answer':
          'No, there is no minimum order amount. You can purchase any quantity of products.',
    },
    {
      'question': 'Do you ship internationally?',
      'answer':
          'Yes, we ship to most countries worldwide. Shipping costs and delivery times vary by location.',
    },
    {
      'question': 'How can I track my order?',
      'answer':
          'Once your order ships, you will receive a tracking number via email. Use this number to track your package on our website or the carrier\'s website.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Help & Support')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Contact Section
            Container(
              color: AppColors.dividerColor,
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(
                    Icons.headset_mic_outlined,
                    size: 48,
                    color: AppColors.primaryColor,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Need Help?',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Our customer support team is here to help you',
                    style: Theme.of(context).textTheme.bodySmall,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildContactOption(
                        Icons.email_outlined,
                        'Email',
                        'Sreyninun@NNhop.com',
                      ),
                      _buildContactOption(
                        Icons.phone_outlined,
                        'Phone',
                        '+855 12 936 255',
                      ),
                      _buildContactOption(
                        Icons.chat_outlined,
                        'Chat',
                        'Live Support',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // FAQs Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Frequently Asked Questions',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: faqs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      return Card(
                        child: ExpansionTile(
                          title: Text(
                            faqs[index]['question']!,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Text(
                                faqs[index]['answer']!,
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactOption(IconData icon, String title, String value) {
    return Column(
      children: [
        Icon(icon, color: AppColors.primaryColor, size: 32),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
