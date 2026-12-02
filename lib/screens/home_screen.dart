import 'package:flutter/material.dart';

import '../widgets/home_header.dart';
import '../widgets/service_grid.dart';
import '../widgets/promo_banner.dart';
import '../widgets/wallet_section.dart';
import '../widgets/section_title.dart';
import '../widgets/restaurant_section.dart';
import '../widgets/food_categories.dart';
import '../widgets/explore_section.dart';
import '../widgets/deals_section.dart';
import '../widgets/bottom_nav.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HomeHeader(),
              SizedBox(height: 16),

              ServiceGrid(),
              SizedBox(height: 16),

              PromoBanner(),
              SizedBox(height: 16),

              WalletSection(),

              SectionTitle('Order again'),
              RestaurantSection(),

              SectionTitle('Popular on Grab'),
              FoodCategories(),

              SectionTitle('Explore more services'),
              ExploreSection(),

              SectionTitle('Deals & promotions'),
              DealsSection(),

              SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNav(),
    );
  }
}