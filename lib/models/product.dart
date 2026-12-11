/// Ürün veri modeli (fromJson / toJson).
/// Kaynak: wantapi.com/products.php yapısının JSON simülasyonu.
class Product {
  final int id;
  final String name;
  final String tagline;
  final String description;
  final String priceLabel;
  final String currency;
  final String image;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.priceLabel,
    required this.currency,
    required this.image,
    required this.specs,
  });

  /// "$2,499" gibi fiyat metnini sepet toplamı için sayıya çevirir.
  double get priceValue {
    final cleaned = priceLabel.replaceAll(RegExp(r'[^0-9.]'), '');
    return double.tryParse(cleaned) ?? 0;
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    final rawSpecs = json['specs'];
    final specs = <String, String>{};
    if (rawSpecs is Map) {
      rawSpecs.forEach((key, value) {
        specs['$key'] = '$value';
      });
    }

    return Product(
      id: json['id'] as int,
      name: json['name'] as String,
      tagline: (json['tagline'] ?? '') as String,
      description: (json['description'] ?? '') as String,
      priceLabel: (json['price'] ?? '') as String,
      currency: (json['currency'] ?? 'USD') as String,
      image: (json['image'] ?? '') as String,
      specs: specs,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'tagline': tagline,
        'description': description,
        'price': priceLabel,
        'currency': currency,
        'image': image,
        'specs': specs,
      };
}
