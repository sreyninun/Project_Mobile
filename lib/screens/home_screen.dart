import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import '../config/app_colors.dart';
import '../models/product.dart';
import '../providers/user_provider.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/category_card.dart';
import '../widgets/product_card.dart';
import '../screens/profile_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<String> bannerImages = [
    'assets/images/Banner.png',
    'assets/images/Discount_Image.jpg',
    'assets/images/Shop_banner.png',
  ];
  int activeBannerIndex = 0;

  final List<String> categories = [
    'All',
    'Electronics',
    'Footwear',
    'Bags',
    'Clothing',
    'Accessories',
  ];
  final List<IconData> categoryIcons = [
    Icons.apps_rounded,
    Icons.devices_rounded,
    Icons.hiking_rounded,
    Icons.backpack_rounded,
    Icons.local_offer_rounded,
    Icons.watch_rounded,
  ];

  String _selectedCategory = 'All';
  String _searchQuery = '';
  List<Product> _filteredProducts = Product.sampleProducts;
  RangeValues _currentRangeValues = const RangeValues(0, 500);

  void _filterProducts() {
    setState(() {
      _filteredProducts = Product.sampleProducts.where((product) {
        final matchesCategory =
            _selectedCategory == 'All' || product.category == _selectedCategory;
        final matchesSearch = product.name.toLowerCase().contains(
          _searchQuery.toLowerCase(),
        );
        final matchesPrice =
            product.price >= _currentRangeValues.start &&
            product.price <= _currentRangeValues.end;
        return matchesCategory && matchesSearch && matchesPrice;
      }).toList();
    });
  }

  void _toggleFavorite(Product product) {
    setState(() {
      final index = _filteredProducts.indexOf(product);
      if (index != -1) {
        _filteredProducts[index] = product.copyWith(
          isFavorite: !product.isFavorite,
        );
      }
    });
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Filters', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 24),
              Text(
                'Categories',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: categories
                    .map(
                      (category) => FilterChip(
                        label: Text(category),
                        selected: _selectedCategory == category,
                        onSelected: (_) {
                          setState(() => _selectedCategory = category);
                          _filterProducts();
                          Navigator.pop(context);
                        },
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 24),
              Text(
                'Price Range',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              RangeSlider(
                values: _currentRangeValues,
                min: 0,
                max: 500,
                divisions: 10,
                labels: RangeLabels(
                  _currentRangeValues.start.round().toString(),
                  _currentRangeValues.end.round().toString(),
                ),
                onChanged: (RangeValues values) {
                  setModalState(() => _currentRangeValues = values);
                  setState(() => _currentRangeValues = values);
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    _filterProducts();
                    Navigator.pop(context);
                  },
                  child: const Text('Apply Filters'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ================= Profile & Greeting Row =================
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    // ← ប្រើ getImageProvider() handle ទាំង Web និង Mobile
                    Consumer<UserProvider>(
                      builder: (context, userProvider, _) => GestureDetector(
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const ProfileScreen(),
                            ),
                          );
                        },
                        child: CircleAvatar(
                          radius: 28,
                          backgroundColor: AppColors.primaryColor.withOpacity(
                            0.15,
                          ),
                          backgroundImage: userProvider.getImageProvider(),
                          child: !userProvider.hasProfileImage
                              ? const Icon(
                                  Icons.person,
                                  size: 28,
                                  color: AppColors.primaryColor,
                                )
                              : null,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Consumer<UserProvider>(
                        builder: (context, userProvider, _) => Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Hello, ${userProvider.username}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Good Morning!',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.textLight,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.notifications_outlined,
                            size: 28,
                          ),
                          onPressed: () {
                            Navigator.of(context).pushNamed('/notifications');
                          },
                        ),
                        Positioned(
                          right: 6,
                          top: 6,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Text(
                              '3',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // ================= Search Bar =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: CustomSearchBar(
                  onChanged: (value) {
                    _searchQuery = value;
                    _filterProducts();
                  },
                  onFilterTap: _showFilterBottomSheet,
                ),
              ),

              const SizedBox(height: 16),

              // ================= Banner Carousel =================
              CarouselSlider.builder(
                itemCount: bannerImages.length,
                options: CarouselOptions(
                  height: 160,
                  autoPlay: true,
                  autoPlayInterval: const Duration(seconds: 3),
                  enlargeCenterPage: true,
                  viewportFraction: 0.9,
                  onPageChanged: (index, reason) {
                    setState(() => activeBannerIndex = index);
                  },
                ),
                itemBuilder: (context, index, realIndex) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      bannerImages[index],
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  );
                },
              ),

              const SizedBox(height: 8),

              // ================= Banner Dots =================
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  bannerImages.length,
                  (index) => Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: activeBannerIndex == index
                          ? AppColors.primaryColor
                          : AppColors.textLight.withOpacity(0.4),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ================= Categories =================
              SizedBox(
                height: 100,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(
                      categories.length,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 12),
                        child: CategoryCard(
                          category: categories[index],
                          icon: categoryIcons[index],
                          isSelected: _selectedCategory == categories[index],
                          onTap: () {
                            setState(
                              () => _selectedCategory = categories[index],
                            );
                            _filterProducts();
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // ================= Products Grid =================
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: _filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = _filteredProducts[index];
                    return ProductCard(
                      product: product,
                      onTap: () {
                        Navigator.of(
                          context,
                        ).pushNamed('/product-details', arguments: product);
                      },
                      onFavoriteTap: () => _toggleFavorite(product),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
