import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:prueba_tecnica/common/utils/utils.dart';
import 'package:prueba_tecnica/models/product.dart';

class ProductImageCard extends StatelessWidget {
  final Product product;

  const ProductImageCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: CachedNetworkImage(
            imageUrl: normalizeImageUrl(product.imageUrl) ?? '',
            fit: BoxFit.contain,
            placeholder:
                (context, url) => Container(
                  color: Colors.grey[100],
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
            errorWidget:
                (context, url, error) => Container(
                  color: Colors.grey[100],
                  child: const Icon(
                    Icons.image_not_supported,
                    size: 52,
                    color: Colors.grey,
                  ),
                ),
          ),
        ),
      ),
    );
  }
}
