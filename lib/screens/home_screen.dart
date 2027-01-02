
import 'package:flutter/material.dart';
import 'food_details_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';
import '../cart_manager.dart';
import '../favorites_manager.dart';
import 'cart_screen.dart';
import 'api_demo_screen.dart';
import 'permission_demo_screen.dart';
import 'token_demo_screen.dart';

const Color burgundy = Color(0xFF651D32);
const Color gold = Color(0xFFD6A65D);
const Color ivory = Color(0xFFF8F0E5);
const Color cocoa = Color(0xFF49332F);

class FoodItem {
  final String name;
  final String category;
  final String description;
  final int price;
  final double rating;
  final String imageUrl;
  final IconData icon;

  const FoodItem({
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.icon,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'All';
  int selectedIndex = 0;

  final List<String> categories = [
    'All',
    'Burgers',
    'Pizza',
    'Pasta',
    'Desserts',
    'Sides',
    'Drinks',
  ];

  final List<FoodItem> foods = [
    // BURGERS
    FoodItem(
      name: 'Signature Burger',
      category: 'Burgers',
      description: 'Juicy grilled burger with fresh vegetables and special sauce.',
      price: 850,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800',
      icon: Icons.lunch_dining,
    ),
    FoodItem(
      name: 'Crispy Chicken Burger',
      category: 'Burgers',
      description: 'Crispy chicken fillet with fresh lettuce and creamy sauce.',
      price: 750,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1606755962773-d324e0a13086?w=800',
      icon: Icons.lunch_dining,
    ),
    FoodItem(
      name: 'Zinger Supreme',
      category: 'Burgers',
      description: 'Crunchy chicken burger with a delicious spicy sauce.',
      price: 800,
      rating: 4.7,
      imageUrl: 'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=800',
      icon: Icons.lunch_dining,
    ),

    // PIZZA
    FoodItem(
      name: 'Royal Pizza',
      category: 'Pizza',
      description: 'Delicious pizza topped with cheese and fresh ingredients.',
      price: 1200,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1513104890138-7c749659a591?w=800',
      icon: Icons.local_pizza,
    ),
    FoodItem(
      name: 'Pepperoni Pizza',
      category: 'Pizza',
      description: 'Classic pepperoni pizza with rich melted cheese.',
      price: 1400,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=800',
      icon: Icons.local_pizza,
    ),
    FoodItem(
      name: 'Fajita Pizza',
      category: 'Pizza',
      description: 'Chicken fajita pizza with peppers and special seasoning.',
      price: 1350,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?w=800',
      icon: Icons.local_pizza,
    ),
    FoodItem(
      name: 'Creamy Cheese Pizza',
      category: 'Pizza',
      description: 'A cheesy delight with a creamy and rich topping.',
      price: 1450,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1579751626657-72bc17010498?w=800',
      icon: Icons.local_pizza,
    ),

    // PASTA
    FoodItem(
      name: 'Creamy Alfredo',
      category: 'Pasta',
      description: 'Creamy white sauce pasta with a rich and delicious taste.',
      price: 950,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?w=800',
      icon: Icons.dinner_dining,
    ),
    FoodItem(
      name: 'Chicken Alfredo',
      category: 'Pasta',
      description: 'Tender chicken served with creamy Alfredo pasta.',
      price: 1100,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1645112411341-6c4fd023714a?w=800',
      icon: Icons.dinner_dining,
    ),
    FoodItem(
      name: 'Creamy Mac & Cheese',
      category: 'Pasta',
      description: 'Macaroni covered in a smooth and cheesy sauce.',
      price: 850,
      rating: 4.7,
      imageUrl: 'https://images.unsplash.com/photo-1543339494-b4cd4f7ba686?w=800',
      icon: Icons.dinner_dining,
    ),
    FoodItem(
      name: 'Spicy Arrabbiata',
      category: 'Pasta',
      description: 'Italian pasta tossed in a spicy tomato sauce.',
      price: 900,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?w=800',
      icon: Icons.dinner_dining,
    ),

    // DESSERTS
    FoodItem(
      name: 'Chocolate Delight',
      category: 'Desserts',
      description: 'A rich chocolate dessert for your sweet cravings.',
      price: 550,
      rating: 4.7,
      imageUrl: 'https://images.unsplash.com/photo-1563805042-7684c019e1cb?w=800',
      icon: Icons.cake,
    ),
    FoodItem(
      name: 'Chocolate Lava Cake',
      category: 'Desserts',
      description: 'Warm chocolate cake with a soft chocolate center.',
      price: 650,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=800',
      icon: Icons.cake,
    ),
    FoodItem(
      name: 'Lotus Cheesecake',
      category: 'Desserts',
      description: 'Smooth cheesecake with a delicious Lotus biscuit topping.',
      price: 700,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1533134242443-d4fd215305ad?w=800',
      icon: Icons.cake,
    ),
    FoodItem(
      name: 'Brownie Sundae',
      category: 'Desserts',
      description: 'Chocolate brownie served with a creamy ice cream scoop.',
      price: 600,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1564355808539-22fda35bed7e?w=800',
      icon: Icons.icecream,
    ),

    // SIDES
    FoodItem(
      name: 'Loaded Fries',
      category: 'Sides',
      description: 'Crispy fries topped with cheese and delicious sauces.',
      price: 450,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1573080496219-bb080dd4f877?w=800',
      icon: Icons.fastfood,
    ),
    FoodItem(
      name: 'Garlic Bread',
      category: 'Sides',
      description: 'Freshly baked bread with buttery garlic flavor.',
      price: 350,
      rating: 4.7,
      imageUrl: 'https://images.unsplash.com/photo-1619531040576-f9416740661b?w=800',
      icon: Icons.bakery_dining,
    ),
    FoodItem(
      name: 'Crispy Nuggets',
      category: 'Sides',
      description: 'Golden crispy chicken nuggets with dipping sauce.',
      price: 500,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1562967914-608f82629710?w=800',
      icon: Icons.fastfood,
    ),

    // DRINKS
    FoodItem(
      name: 'Strawberry Shake',
      category: 'Drinks',
      description: 'A refreshing strawberry milkshake.',
      price: 400,
      rating: 4.8,
      imageUrl: 'https://images.unsplash.com/photo-1572490122747-3968b75cc699?w=800',
      icon: Icons.local_drink,
    ),
    FoodItem(
      name: 'Cold Coffee',
      category: 'Drinks',
      description: 'Chilled coffee with a smooth creamy finish.',
      price: 450,
      rating: 4.9,
      imageUrl: 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?w=800',
      icon: Icons.local_cafe,
    ),
  ];

  void showFoodMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredFoods = selectedCategory == 'All'
        ? foods
        : foods.where((food) => food.category == selectedCategory).toList();

    return Scaffold(
      backgroundColor: ivory,

      appBar: AppBar(
        backgroundColor: ivory,
        elevation: 0,
        title: const Text(
          'FLAVORIA',
          style: TextStyle(
            color: burgundy,
            fontSize: 23,
            fontWeight: FontWeight.bold,
            letterSpacing: 3,
          ),
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ApiDemoScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.cloud_download_outlined,
              color: burgundy,
            ),
            label: const Text(
              'API TEST',
              style: TextStyle(
                color: burgundy,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),

          TextButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const PermissionDemoScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.security_outlined,
              color: burgundy,
            ),
            label: const Text(
              'PERMISSIONS',
              style: TextStyle(
                color: burgundy,
                fontWeight: FontWeight.bold,
                fontSize: 10,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: AnimatedBuilder(
              animation: CartManager.instance,
              builder: (context, child) {
                final cartCount = CartManager.instance.itemCount;

                return Stack(
                  children: [
                    IconButton(
                      onPressed: () {
                        setState(() {
                          selectedIndex = 2;
                        });
                      },
                      icon: const Icon(
                        Icons.shopping_bag_outlined,
                        color: burgundy,
                        size: 27,
                      ),
                    ),
                    if (cartCount > 0)
                      Positioned(
                        right: 5,
                        top: 4,
                        child: CircleAvatar(
                          radius: 9,
                          backgroundColor: gold,
                          child: Text(
                            '$cartCount',
                            style: const TextStyle(
                              fontSize: 10,
                              color: burgundy,
                            ),
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ],
      ),

      body: selectedIndex == 0
          ? SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    const Text(
                      'Discover Delicious',
                      style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.bold,
                        color: burgundy,
                      ),
                    ),
                    const Text(
                      'Moments',
                      style: TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.bold,
                        color: gold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Fresh flavors, unforgettable experiences.',
                      style: TextStyle(fontSize: 14, color: cocoa),
                    ),

const SizedBox(height: 12),

OutlinedButton.icon(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TokenDemoScreen(),
      ),
    );
  },
  icon: const Icon(Icons.lock_outline),
  label: const Text('SECURE TOKEN STORAGE'),
  style: OutlinedButton.styleFrom(
    foregroundColor: burgundy,
    side: const BorderSide(color: gold),
  ),
),

const SizedBox(height: 12),

                    const SizedBox(height: 25),

                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        color: burgundy,
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://images.unsplash.com/photo-1546549032-9571cd6b27df?w=1200',
                          ),
                          fit: BoxFit.cover,
                          opacity: 0.48,
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'SPECIAL SELECTION',
                              style: TextStyle(
                                color: gold,
                                fontSize: 12,
                                letterSpacing: 2,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Where Every Bite Becomes a Masterpiece.',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    const Text(
                      'Explore Categories',
                      style: TextStyle(
                        color: burgundy,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: categories.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final category = categories[index];
                          final isSelected = selectedCategory == category;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedCategory = category;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 19,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected ? burgundy : Colors.white,
                                borderRadius: BorderRadius.circular(25),
                                border: Border.all(
                                  color: isSelected ? burgundy : gold,
                                ),
                              ),
                              child: Text(
                                category,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : burgundy,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 25),

                    Text(
                      selectedCategory == 'All'
                          ? 'Our Special Menu'
                          : selectedCategory,
                      style: const TextStyle(
                        color: burgundy,
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredFoods.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 16,
                        childAspectRatio: 0.69,
                      ),
                      itemBuilder: (context, index) {
                        final food = filteredFoods[index];

                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    FoodDetailsScreen(food: food),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.07),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(18),
                                  ),
                                  child: Stack(
                                    children: [
                                      Image.network(
                                        food.imageUrl,
                                        height: 125,
                                        width: double.infinity,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Container(
                                            height: 125,
                                            width: double.infinity,
                                            color: ivory,
                                            child: const Center(
                                              child: Icon(
                                                Icons.image_not_supported_outlined,
                                                color: burgundy,
                                                size: 35,
                                              ),
                                            ),
                                          );
                                        },
                                      ),

                                      Positioned(
                                        top: 8,
                                        right: 8,
                                        child: AnimatedBuilder(
                                          animation: FavoritesManager.instance,
                                          builder: (context, child) {
                                            final isFavorite =
                                                FavoritesManager.instance
                                                    .isFavorite(food);

                                            return Material(
                                              color: Colors.white.withValues(
                                                alpha: 0.92,
                                              ),
                                              shape: const CircleBorder(),
                                              child: IconButton(
                                                onPressed: () {
                                                  FavoritesManager.instance
                                                      .toggleFavorite(food);

                                                  showFoodMessage(
                                                    isFavorite
                                                        ? '${food.name} removed from favorites'
                                                        : '${food.name} added to favorites',
                                                  );
                                                },
                                                icon: Icon(
                                                  isFavorite
                                                      ? Icons.favorite
                                                      : Icons.favorite_border,
                                                  color: isFavorite
                                                      ? Colors.red
                                                      : burgundy,
                                                  size: 22,
                                                ),
                                                constraints:
                                                    const BoxConstraints(
                                                  minWidth: 40,
                                                  minHeight: 40,
                                                ),
                                                padding: EdgeInsets.zero,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(11),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        food.name,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          color: burgundy,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 6),

                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.star,
                                            color: gold,
                                            size: 16,
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            food.rating.toString(),
                                            style: const TextStyle(
                                              color: cocoa,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),

                                      const SizedBox(height: 7),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Flexible(
                                            child: Text(
                                              'Rs. ${food.price}',
                                              style: const TextStyle(
                                                color: burgundy,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ),

                                          GestureDetector(
                                            onTap: () {
                                              CartManager.instance
                                                  .addItem(food);

                                              showFoodMessage(
                                                '${food.name} added to cart',
                                              );
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.all(7),
                                              decoration: BoxDecoration(
                                                color: burgundy,
                                                borderRadius:
                                                    BorderRadius.circular(9),
                                              ),
                                              child: const Icon(
                                                Icons.add,
                                                color: Colors.white,
                                                size: 18,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            )
          : selectedIndex == 1
              ? const FavoritesScreen()
              : selectedIndex == 2
                  ? const CartScreen()
                  : const ProfileScreen(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: burgundy,
        unselectedItemColor: cocoa.withValues(alpha: 0.6),
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontSize: 12,
        ),
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            activeIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
