import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({Key? key}) : super(key: key);

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final List<Map<String, dynamic>> notifications = [
    {
      'icon': Icons.shopping_bag_outlined,
      'title': 'Order Confirmed',
      'subtitle': 'Your order #ORD001 has been confirmed',
      'time': '2 hours ago',
      'isRead': false,
      'isSelected': false,
    },
    {
      'icon': Icons.local_shipping_outlined,
      'title': 'Order Shipped',
      'subtitle': 'Your order has been shipped. Track it now!',
      'time': '1 day ago',
      'isRead': true,
      'isSelected': false,
    },
    {
      'icon': Icons.favorite_outline,
      'title': 'Item Back in Stock',
      'subtitle': 'Premium Headphones is back in stock',
      'time': '3 days ago',
      'isRead': true,
      'isSelected': false,
    },
    {
      'icon': Icons.local_offer_outlined,
      'title': 'Special Offer',
      'subtitle': 'Get 50% off on selected items',
      'time': '5 days ago',
      'isRead': true,
      'isSelected': false,
    },
  ];

  bool _isSelectionMode = false;

  int get _selectedCount =>
      notifications.where((n) => n['isSelected'] == true).length;

  void _markAllAsRead() {
    setState(() {
      for (var n in notifications) {
        n['isRead'] = true;
      }
    });
  }

  void _markSelectedAsRead() {
    setState(() {
      for (var n in notifications) {
        if (n['isSelected'] == true) {
          n['isRead'] = true;
          n['isSelected'] = false;
        }
      }
      _isSelectionMode = false;
    });
  }

  void _deleteSelected() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Notifications'),
        content: Text(
          'Are you sure you want to delete $_selectedCount notification(s)?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                notifications.removeWhere((n) => n['isSelected'] == true);
                _isSelectionMode = false;
              });
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _toggleSelectAll() {
    setState(() {
      final allSelected = _selectedCount == notifications.length;
      for (var n in notifications) {
        n['isSelected'] = !allSelected;
      }
    });
  }

  void _cancelSelection() {
    setState(() {
      for (var n in notifications) {
        n['isSelected'] = false;
      }
      _isSelectionMode = false;
    });
  }

  // ← Enter selection mode
  void _enterSelectionMode(int index) {
    setState(() {
      _isSelectionMode = true;
      notifications[index]['isSelected'] = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          _isSelectionMode ? '$_selectedCount Selected' : 'Notifications',
        ),
        centerTitle: true,
        leading: _isSelectionMode
            ? IconButton(
                icon: const Icon(Icons.close),
                onPressed: _cancelSelection,
              )
            : null,
        actions: [
          if (_isSelectionMode) ...[
            TextButton(
              onPressed: _toggleSelectAll,
              child: Text(
                _selectedCount == notifications.length
                    ? 'Deselect All'
                    : 'Select All',
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ] else ...[
            // ← ប្រើ Select button ជំនួស Long Press
            IconButton(
              icon: const Icon(Icons.checklist_outlined),
              tooltip: 'Select',
              onPressed: () {
                setState(() => _isSelectionMode = true);
              },
            ),
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text(
                'Mark all read',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ],
      ),

      // ← Bottom Action Bar
      bottomNavigationBar: _isSelectionMode && _selectedCount > 0
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.done_all),
                      label: const Text('Mark as Read'),
                      onPressed: _markSelectedAsRead,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Delete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: _deleteSelected,
                    ),
                  ),
                ],
              ),
            )
          : null,

      body: notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 80,
                    color: Colors.grey.shade300,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No Notifications',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final notification = notifications[index];
                final isSelected = notification['isSelected'] == true;
                final isRead = notification['isRead'] == true;

                return GestureDetector(
                  onTap: () {
                    if (_isSelectionMode) {
                      setState(() {
                        notification['isSelected'] = !isSelected;
                        if (_selectedCount == 0) {
                          _isSelectionMode = false;
                        }
                      });
                    } else {
                      setState(() => notification['isRead'] = true);
                    }
                  },
                  // ← Long press ដំណើរការ Mobile
                  onLongPress: () => _enterSelectionMode(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: isSelected
                          ? Border.all(color: AppColors.primaryColor, width: 2)
                          : null,
                    ),
                    child: Card(
                      margin: EdgeInsets.zero,
                      color: isSelected
                          ? AppColors.primaryColor.withOpacity(0.08)
                          : !isRead
                          ? AppColors.primaryColor.withOpacity(0.05)
                          : null,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ← Checkbox
                            if (_isSelectionMode)
                              Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: Checkbox(
                                  value: isSelected,
                                  activeColor: AppColors.primaryColor,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  onChanged: (value) {
                                    setState(() {
                                      notification['isSelected'] = value;
                                      if (_selectedCount == 0) {
                                        _isSelectionMode = false;
                                      }
                                    });
                                  },
                                ),
                              ),

                            // ← Icon
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primaryColor.withOpacity(0.2)
                                    : AppColors.primaryColor.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                notification['icon'],
                                color: AppColors.primaryColor,
                              ),
                            ),
                            const SizedBox(width: 12),

                            // ← Content
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    notification['title'],
                                    style: TextStyle(
                                      fontWeight: isRead
                                          ? FontWeight.normal
                                          : FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notification['subtitle'],
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodySmall,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notification['time'],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textLight,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // ← Unread dot
                            if (!isRead && !_isSelectionMode)
                              Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
