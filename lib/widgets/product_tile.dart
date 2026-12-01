import 'package:flutter/material.dart';

import '../models/product.dart';

class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, this.onTap});

  final Product product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return ListTile(
      onTap: onTap,
      minLeadingWidth: 52,
      leading: SizedBox(
        width: 52,
        height: 52,
        child: Image.asset(
          product.imagePath,
          fit: BoxFit.cover,
          semanticLabel: product.name,
        ),
      ),
      title: Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        'PHP ${product.price.toStringAsFixed(2)}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(color: scheme.primary),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
