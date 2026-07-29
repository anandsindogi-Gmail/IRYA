import 'package:flutter/material.dart';

class StoreChip extends StatelessWidget {
  final String name;

  const StoreChip({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        name,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
      avatar: const Icon(
        Icons.storefront,
        size: 18,
      ),
      backgroundColor: Colors.green.shade50,
      side: BorderSide(
        color: Colors.green.shade200,
      ),
    );
  }
}