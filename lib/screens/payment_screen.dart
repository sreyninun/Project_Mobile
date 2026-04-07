import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class PaymentMethod {
  final String id;
  final String type; // 'card', 'aba', 'wing', 'acleda'
  final String title;
  final String subtitle;
  bool isDefault;

  PaymentMethod({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    this.isDefault = false,
  });
}

class PaymentScreen extends StatefulWidget {
  final bool selectMode;
  const PaymentScreen({Key? key, this.selectMode = false}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  List<PaymentMethod> _methods = [
    PaymentMethod(
      id: '1',
      type: 'aba',
      title: 'ABA Bank',
      subtitle: '**** 4521',
      isDefault: true,
    ),
    PaymentMethod(
      id: '2',
      type: 'wing',
      title: 'Wing Money',
      subtitle: '+855 12 345 678',
      isDefault: false,
    ),
    PaymentMethod(
      id: '3',
      type: 'card',
      title: 'Visa Card',
      subtitle: '**** **** **** 1234',
      isDefault: false,
    ),
  ];

  String? _selectedId;

  IconData _getIcon(String type) {
    switch (type) {
      case 'aba':
        return Icons.account_balance;
      case 'wing':
        return Icons.phone_android;
      case 'acleda':
        return Icons.account_balance_wallet;
      case 'card':
        return Icons.credit_card;
      default:
        return Icons.payment;
    }
  }

  Color _getColor(String type) {
    switch (type) {
      case 'aba':
        return Colors.blue;
      case 'wing':
        return Colors.orange;
      case 'acleda':
        return Colors.green;
      case 'card':
        return Colors.purple;
      default:
        return AppColors.primaryColor;
    }
  }

  void _showAddPaymentSheet() {
    String selectedType = 'aba';
    final titleController = TextEditingController();
    final subtitleController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setSheetState) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 20,
            right: 20,
            top: 20,
          ),
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Add Payment Method',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  value: selectedType,
                  decoration: InputDecoration(
                    labelText: 'Payment Type',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'aba', child: Text('ABA Bank')),
                    DropdownMenuItem(value: 'wing', child: Text('Wing Money')),
                    DropdownMenuItem(
                      value: 'acleda',
                      child: Text('ACLEDA Bank'),
                    ),
                    DropdownMenuItem(
                      value: 'card',
                      child: Text('Credit/Debit Card'),
                    ),
                  ],
                  onChanged: (v) => setSheetState(() => selectedType = v!),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: titleController,
                  decoration: InputDecoration(
                    labelText: 'Account Name',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: subtitleController,
                  decoration: InputDecoration(
                    labelText: 'Account Number / Phone',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  validator: (v) => v!.isEmpty ? 'Required' : null,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        setState(() {
                          _methods.add(
                            PaymentMethod(
                              id: DateTime.now().toString(),
                              type: selectedType,
                              title: titleController.text,
                              subtitle: subtitleController.text,
                            ),
                          );
                        });
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('Add Payment'),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.selectMode ? 'Select Payment' : 'Payment Methods'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddPaymentSheet,
        icon: const Icon(Icons.add),
        label: const Text('Add Method'),
      ),
      body: _methods.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.credit_card_off_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'No payment methods yet',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _methods.length,
              itemBuilder: (context, index) {
                final method = _methods[index];
                final isSelected = widget.selectMode
                    ? _selectedId == method.id
                    : method.isDefault;

                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: isSelected
                        ? const BorderSide(
                            color: AppColors.primaryColor,
                            width: 2,
                          )
                        : BorderSide.none,
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: CircleAvatar(
                      backgroundColor: _getColor(method.type).withOpacity(0.15),
                      child: Icon(
                        _getIcon(method.type),
                        color: _getColor(method.type),
                      ),
                    ),
                    title: Row(
                      children: [
                        Text(
                          method.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        if (method.isDefault) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Default',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(method.subtitle),
                    ),
                    trailing: PopupMenuButton(
                      itemBuilder: (context) => [
                        if (!method.isDefault)
                          const PopupMenuItem(
                            value: 'default',
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_outline),
                                SizedBox(width: 8),
                                Text('Set Default'),
                              ],
                            ),
                          ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline, color: Colors.red),
                              SizedBox(width: 8),
                              Text(
                                'Delete',
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ],
                      onSelected: (value) {
                        if (value == 'default') {
                          setState(() {
                            for (var m in _methods) {
                              m.isDefault = false;
                            }
                            method.isDefault = true;
                          });
                        } else if (value == 'delete') {
                          setState(() => _methods.remove(method));
                        }
                      },
                    ),
                    onTap: widget.selectMode
                        ? () {
                            setState(() => _selectedId = method.id);
                            Navigator.pop(context, method);
                          }
                        : null,
                  ),
                );
              },
            ),
    );
  }
}
