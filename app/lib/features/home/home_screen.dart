import 'package:flutter/material.dart';
import 'package:app/shared/widgets/search_bar_widget.dart';
import 'package:app/shared/widgets/store_chip.dart';
import 'package:app/shared/widgets/deal_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'IRYA',
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'Search Once. Shop Smarter.',
                textAlign: TextAlign.center,
                style: textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 24),

            const SearchBarWidget(),

            const SizedBox(height: 32),

            Text(
              'Compare Across',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            const Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                StoreChip(name: 'Amazon'),
                StoreChip(name: 'Flipkart'),
                StoreChip(name: 'Blinkit'),
                StoreChip(name: 'Zepto'),
                StoreChip(name: 'BigBasket'),
                StoreChip(name: 'JioMart'),
              ],
            ),

            const SizedBox(height: 36),

            Text(
              "Today's Best Deals",
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            const DealCard(
              productName: 'iPhone 16',
              price: '₹72,999',
              store: 'Amazon',
            ),

            const DealCard(
              productName: 'Amul Taaza 1L',
              price: '₹64',
              store: 'Blinkit',
            ),

            const DealCard(
              productName: 'Tata Tea Gold',
              price: '₹172',
              store: 'BigBasket',
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}