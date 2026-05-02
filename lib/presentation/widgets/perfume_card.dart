import 'package:flutter/material.dart';

class PerfumeCard extends StatelessWidget {
  final String name;
  final String brand;
  final double price;
  final String imageUrl;
  final VoidCallback onAdd;

  const PerfumeCard({
    super.key,
    required this.name,
    required this.brand,
    required this.price,
    required this.imageUrl,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Imagen más chica
        Container(
          height: 85, // 🔥 clave
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey[100],
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
            ),
          ),
        ),

        const SizedBox(height: 2),

        Text(
          brand.toUpperCase(),
          style: const TextStyle(fontSize: 9, color: Colors.grey),
        ),

        Text(
          name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
        ),

        Text(
          '\$${price.toStringAsFixed(0)}',
          style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 2),

        SizedBox(
          height: 24,
          width: double.infinity,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: onAdd,
            child: const Text("Agregar", style: TextStyle(fontSize: 10)),
          ),
        ),
      ],
    );
  }
}
