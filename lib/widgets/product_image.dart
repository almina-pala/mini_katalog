import 'package:flutter/material.dart';

/// http ile başlıyorsa Image.network, aksi halde Image.asset.
class ProductImage extends StatelessWidget {
  final String path;
  final BoxFit fit;

  const ProductImage({
    super.key,
    required this.path,
    this.fit = BoxFit.contain,
  });

  Widget _placeholder() => Container(
        color: Colors.grey.shade100,
        alignment: Alignment.center,
        child: Icon(Icons.image_outlined, color: Colors.grey.shade400, size: 40),
      );

  @override
  Widget build(BuildContext context) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        fit: fit,
        errorBuilder: (_, __, ___) => _placeholder(),
      );
    }
    return Image.asset(
      path,
      fit: fit,
      errorBuilder: (_, __, ___) => _placeholder(),
    );
  }
}
