import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'promo_banner.dart';

class DealsSection extends StatelessWidget {
  const DealsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(
            width: 290,
            child: PromoCard(
              'GrabFood',
              'Up to 50% OFF',
              'Order now',
              '🍔',
              green,
            ),
          ),

          SizedBox(
            width: 290,
            child: PromoCard(
              'GrabMart',
              'Save up to 40%',
              'Shop now',
              '🛍️',
              Colors.orange.shade800,
            ),
          ),
        ],
      ),
    );
  }
}