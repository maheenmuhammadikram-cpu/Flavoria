import 'package:flutter/material.dart';
import '../cart_manager.dart';
import '../favorites_manager.dart';

const Color favBurgundy = Color(0xFF651D32);
const Color favGold = Color(0xFFD6A65D);
const Color favIvory = Color(0xFFF8F0E5);
const Color favCocoa = Color(0xFF49332F);

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = FavoritesManager.instance;

    return Scaffold(
      backgroundColor: favIvory,
      appBar: AppBar(
        backgroundColor: favIvory,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
            color: favBurgundy,
          ),
        ),
        title: const Text(
          'My Favorites',
          style: TextStyle(
            color: favBurgundy,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: AnimatedBuilder(
        animation: favorites,
        builder: (context, child) {
          if (favorites.favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.favorite_border,
                    size: 80,
                    color: favGold,
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'No Favorites Yet',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: favBurgundy,
                    ),
                  ),
                  const SizedBox(height: 9),
                  const Text(
                    'Save your favourite dishes here!',
                    style: TextStyle(
                      fontSize: 14,
                      color: favCocoa,
                    ),
                  ),
                  const SizedBox(height: 22),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: favBurgundy,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Explore Menu'),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(18),
            itemCount: favorites.favorites.length,
            itemBuilder: (context, index) {
              final food = favorites.favorites[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(13),
                      child: Image.network(
                        food.imageUrl,
                        height: 95,
                        width: 95,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 95,
                            width: 95,
                            color: favIvory,
                            child: const Icon(
                              Icons.image_not_supported_outlined,
                              color: favBurgundy,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            food.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: favBurgundy,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            food.category,
                            style: const TextStyle(
                              color: favCocoa,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Rs. ${food.price}',
                            style: const TextStyle(
                              color: favBurgundy,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            height: 34,
                            child: ElevatedButton(
                              onPressed: () {
                                CartManager.instance.addItem(food);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      '${food.name} added to cart!',
                                    ),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: favBurgundy,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                ),
                              ),
                              child: const Text(
                                'Add to Cart',
                                style: TextStyle(fontSize: 12),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        favorites.removeFavorite(food);
                      },
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                        size: 27,
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}