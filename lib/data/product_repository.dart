import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// JSON simülasyonu: ürünleri assets/data/products.json dosyasından okur.
/// Dosya, eğitim amaçlı https://wantapi.com/products.php çıktısıdır.
class ProductRepository {
  static const assetPath = 'assets/data/products.json';
  static List<Product>? _cache;

  static Future<List<Product>> loadProducts() async {
    if (_cache != null) return _cache!;

    final raw = await rootBundle.loadString(assetPath);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = decoded['data'] as List<dynamic>;
    _cache = list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }
}
