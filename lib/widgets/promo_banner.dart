import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class PromoCard extends StatelessWidget {
  final String brand;
  final String title;
  final String button;
  final String emoji;
  final Color color;

  const PromoCard(
    this.brand,
    this.title,
    this.button,
    this.emoji,
    this.color, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  brand,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$button →',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Text(
            emoji,
            style: const TextStyle(fontSize: 52),
          ),
        ],
      ),
    );
  }
}

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  final controller = PageController(viewportFraction: 0.92);

  int page = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 160,
          child: PageView(
            controller: controller,
            onPageChanged: (value) {
              setState(() {
                page = value;
              });
            },
            children: const [
              PromoCard(
                'GrabTransport',
                'Ride around Phnom Penh',
                'Book a ride',
                '🚗',
                Color(0xFF008D45),
              ),
              PromoCard(
                'GrabFood',
                'Up to 50% OFF',
                'Order now',
                '🍔',
                green,
              ),
              PromoCard(
                'GrabMart',
                'Daily essentials',
                'Shop now',
                '🛒',
                Color(0xFF007A40),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            3,
            (index) => Container(
              margin: const EdgeInsets.all(3),
              width: index == page ? 16 : 7,
              height: 7,
              decoration: BoxDecoration(
                color: index == page ? green : Colors.black12,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}