import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Privacy Policy')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Privacy Policy',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Text(
              'Last Updated: March 2, 2026',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 24),
            _buildSection(
              context,
              '1. Introduction',
              'Shop ("we", "our", or "us") operates the ShopHub mobile application. This page informs you of our policies regarding the collection, use, and disclosure of personal data when you use our application.',
            ),
            _buildSection(
              context,
              '2. Information Collection and Use',
              'We collect several different types of information for various purposes to provide and improve our service to you.',
            ),
            _buildSubSection(context, 'Types of Data Collected:', [
              'Personal Data: Name, email address, phone number, address',
              'Device Information: Device ID, operating system, IP address',
              'Payment Information: Credit card details (processed securely)',
              'Usage Data: Pages visited, time spent, features used',
            ]),
            _buildSection(
              context,
              '3. Use of Data',
              'ShopHub uses the collected data for various purposes:',
            ),
            _buildSubSection(context, 'Purposes:', [
              'To provide and maintain our service',
              'To notify you about changes to our service',
              'To provide customer support',
              'To gather analysis or valuable information',
              'To monitor the usage of our service',
              'To detect, prevent and address technical issues',
            ]),
            _buildSection(
              context,
              '4. Security of Data',
              'The security of your personal data is important to us, but remember that no method of transmission over the Internet or method of electronic storage is 100% secure.',
            ),
            _buildSection(
              context,
              '5. Changes to This Privacy Policy',
              'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page and updating the "Last Updated" date at the top of this Privacy Policy.',
            ),
            _buildSection(
              context,
              '6. Contact Us',
              'If you have any questions about this Privacy Policy, please contact us at privacy@shophub.com',
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        Text(content, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSubSection(
    BuildContext context,
    String title,
    List<String> items,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 8),
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('• '),
                Expanded(child: Text(item)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
