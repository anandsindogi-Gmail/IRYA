import 'package:flutter/material.dart';

class DealCard extends StatelessWidget {
  final String productName;
  final String price;
  final String store;

  const DealCard({
    super.key,
    required this.productName,
    required this.price,
    required this.store,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(
          Icons.local_offer,
          color: Colors.green,
        ),
        title: Text(
          productName,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(store),
        trailing: Text(
          price,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.green,
            fontSize: 18,
          ),
        ),
      ),
    );
  }
}