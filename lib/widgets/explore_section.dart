import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import 'promo_banner.dart';

class ExploreSection extends StatelessWidget {
  const ExploreSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: const [
          SizedBox(
            width: 275,
            child: PromoCard(
              'GrabMart',
              'Daily essentials',
              'Shop now',
              '🛒',
              green,
            ),
          ),

          SizedBox(
            width: 275,
            child: PromoCard(
              'GrabExpress',
              'Send parcels quickly',
              'Send now',
              '📦',
              Colors.blue,
            ),
          ),

          SizedBox(
            width: 275,
            child: PromoCard(
              'Packages',
              'Deliver multiple items',
              'Explore',
              '🎁',
              Colors.deepPurple,
            ),
          ),
        ],
      ),
    );
  }
}