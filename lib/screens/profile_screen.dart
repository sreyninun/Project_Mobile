import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../providers/user_provider.dart';
import 'edit_profile_screen.dart';
import 'change_password_screen.dart';
import 'address_screen.dart';
import 'payment_screen.dart';

class ProfileScreen extends StatefulWidget {
  final bool showBackButton;
  const ProfileScreen({Key? key, this.showBackButton = false})
    : super(key: key);

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 12),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Select Photo',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // ← Camera
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('Take a Photo'),
                onTap: () async {
                  Navigator.pop(context);
                  final XFile? photo = await _picker.pickImage(
                    source: ImageSource.camera,
                    imageQuality: 30, // ← កាត់ទំហំ
                    maxWidth: 200,
                    maxHeight: 200,
                  );
                  if (photo != null) {
                    final bytes = await photo.readAsBytes();
                    userProvider.updateProfileImageBytes(bytes);
                  }
                },
              ),

              // ← Gallery
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('Choose from Gallery'),
                onTap: () async {
                  Navigator.pop(context);
                  final XFile? image = await _picker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 20, // ← កាត់ទំហំ
                    maxWidth: 300,
                    maxHeight: 300,
                  );
                  if (image != null) {
                    final bytes = await image.readAsBytes();
                    userProvider.updateProfileImageBytes(bytes);
                  }
                },
              ),

              Consumer<UserProvider>(
                builder: (context, provider, _) => provider.hasProfileImage
                    ? ListTile(
                        leading: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                        title: const Text(
                          'Remove Photo',
                          style: TextStyle(color: Colors.red),
                        ),
                        onTap: () {
                          Navigator.pop(context);
                          provider.removeProfileImage();
                        },
                      )
                    : const SizedBox.shrink(),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateTo(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Profile'),
            centerTitle: true,
            automaticallyImplyLeading: widget.showBackButton,
            leading: widget.showBackButton
                ? IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () => Navigator.pop(context),
                  )
                : null,
          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                // ================= PROFILE HEADER =================
                Container(
                  width: double.infinity,
                  color: Theme.of(context).dividerColor.withOpacity(0.1),
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  child: Column(
                    children: [
                      Consumer<UserProvider>(
                        builder: (context, provider, _) => Stack(
                          children: [
                            CircleAvatar(
                              radius: 55,
                              backgroundColor: AppColors.primaryColor
                                  .withOpacity(0.15),
                              backgroundImage: provider.getImageProvider(),
                              child: !provider.hasProfileImage
                                  ? const Icon(
                                      Icons.person,
                                      size: 55,
                                      color: AppColors.primaryColor,
                                    )
                                  : null,
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: GestureDetector(
                                onTap: _pickImage,
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    color: AppColors.primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.camera_alt,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        userProvider.username,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        userProvider.email,
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        width: 200,
                        child: ElevatedButton(
                          onPressed: () {
                            _navigateTo(
                              EditProfileScreen(
                                username: userProvider.username,
                                email: userProvider.email,
                              ),
                            );
                          },
                          child: const Text('Edit Profile'),
                        ),
                      ),
                    ],
                  ),
                ),

                // ================= MENU SECTION =================
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _buildProfileMenuItem(
                        Icons.shopping_bag_outlined,
                        'My Orders',
                        'View your order history',
                        () => Navigator.pushNamed(context, '/orders'),
                      ),
                      _buildProfileMenuItem(
                        Icons.location_on_outlined,
                        'Addresses',
                        'Manage your addresses',
                        () => _navigateTo(const AddressScreen()),
                      ),
                      _buildProfileMenuItem(
                        Icons.payment_outlined,
                        'Payment Methods',
                        'Manage payment options',
                        () => _navigateTo(const PaymentScreen()),
                      ),
                      _buildProfileMenuItem(
                        Icons.favorite_outline,
                        'Wishlist',
                        'View saved items',
                        () => Navigator.pushNamed(context, '/favorite'),
                      ),
                      _buildProfileMenuItem(
                        Icons.notifications_outlined,
                        'Notifications',
                        'Manage notifications',
                        () => Navigator.pushNamed(context, '/notifications'),
                      ),
                      _buildProfileMenuItem(
                        Icons.settings_outlined,
                        'Settings',
                        'App preferences',
                        () => Navigator.pushNamed(context, '/settings'),
                      ),
                      _buildProfileMenuItem(
                        Icons.help_outline,
                        'Help & Support',
                        'Get help and support',
                        () => Navigator.pushNamed(context, '/help-center'),
                      ),
                      _buildProfileMenuItem(
                        Icons.privacy_tip_outlined,
                        'Privacy Policy',
                        'Read our privacy policy',
                        () => Navigator.pushNamed(context, '/privacy-policy'),
                      ),
                      _buildProfileMenuItem(
                        Icons.lock_outline,
                        'Change Password',
                        'Update your password',
                        () => _navigateTo(const ChangePasswordScreen()),
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          icon: const Icon(Icons.logout, color: Colors.red),
                          label: const Text(
                            'Sign Out',
                            style: TextStyle(color: Colors.red),
                          ),
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Colors.red),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => _showSignOutDialog(context),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showSignOutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Sign Out', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileMenuItem(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 2,
        margin: const EdgeInsets.only(bottom: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primaryColor),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 13),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
