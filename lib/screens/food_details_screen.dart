import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../cart_manager.dart';

const Color detailsBurgundy = Color(0xFF651D32);
const Color detailsGold = Color(0xFFD6A65D);
const Color detailsIvory = Color(0xFFF8F0E5);
const Color detailsCocoa = Color(0xFF49332F);

class FoodDetailsScreen extends StatelessWidget {
  final FoodItem food;

  const FoodDetailsScreen({
    super.key,
    required this.food,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: detailsIvory,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  food.imageUrl,
                  width: double.infinity,
                  height: 320,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 320,
                      width: double.infinity,
                      color: detailsIvory,
                      child: const Icon(
                        Icons.image_not_supported_outlined,
                        color: detailsBurgundy,
                        size: 55,
                      ),
                    );
                  },
                ),
                Positioned(
                  top: 45,
                  left: 18,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: detailsBurgundy,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    food.category.toUpperCase(),
                    style: const TextStyle(
                      color: detailsGold,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 9),

                  Text(
                    food.name,
                    style: const TextStyle(
                      color: detailsBurgundy,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: detailsGold,
                        size: 21,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '${food.rating} Rating',
                        style: const TextStyle(
                          color: detailsCocoa,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    'About this dish',
                    style: TextStyle(
                      color: detailsBurgundy,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    food.description,
                    style: const TextStyle(
                      color: detailsCocoa,
                      fontSize: 15,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: 28),

                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Price',
                          style: TextStyle(
                            color: detailsCocoa,
                            fontSize: 17,
                          ),
                        ),
                        Text(
                          'Rs. ${food.price}',
                          style: const TextStyle(
                            color: detailsBurgundy,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: detailsBurgundy,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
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
                      child: const Text(
                        'Add to Cart',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}