import 'package:flutter/material.dart';
import '../data/mock_data.dart';

class FoodCategories extends StatelessWidget {
  const FoodCategories({super.key});

  @override
  Widget build(BuildContext context) {
    const colors = [
      Color(0xFFDDF9D7),
      Color(0xFFFFE3DF),
      Color(0xFFFFE8D3),
      Color(0xFFFFF0D6),
      Color(0xFFF2E0FF),
    ];

    return SizedBox(
      height: 108,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            width: 94,
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: colors[index % colors.length],
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  categories[index][0],
                  style: const TextStyle(fontSize: 40),
                ),

                const SizedBox(height: 5),

                Text(
                  categories[index][1],
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}