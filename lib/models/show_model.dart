class ShowModel {
  final int id;
  final String name;
  final String imageUrl;
  final double rating;
  final int ratingCount;
  final double price;
  final String category;
  final String summary;

  ShowModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.rating,
    required this.ratingCount,
    required this.price,
    required this.category,
    required this.summary,
  });

  factory ShowModel.fromJson(Map<String, dynamic> json) {
    final ratingObj = json['rating'];
    return ShowModel(
      id: json['id'] ?? 0,
      name: (json['title'] ?? '').toString(),
      imageUrl: (json['image'] ?? '').toString(),
      rating: (ratingObj?['rate'] ?? 0).toDouble(),
      ratingCount: (ratingObj?['count'] ?? 0).toInt(),
      price: (json['price'] ?? 0).toDouble(),
      category: (json['category'] ?? '').toString(),
      summary: (json['description'] ?? '').toString(),
    );
  }

  factory ShowModel.fromFavorite(Map<dynamic, dynamic> json) {
    return ShowModel(
      id: json['id'] ?? 0,
      name: (json['name'] ?? '').toString(),
      imageUrl: (json['imageUrl'] ?? '').toString(),
      rating: (json['rating'] ?? 0).toDouble(),
      ratingCount: (json['ratingCount'] ?? 0).toInt(),
      price: (json['price'] ?? 0).toDouble(),
      category: (json['category'] ?? '').toString(),
      summary: (json['summary'] ?? '').toString(),
    );
  }

  Map<String, dynamic> toFavoriteMap() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'rating': rating,
      'ratingCount': ratingCount,
      'price': price,
      'category': category,
      'summary': summary,
    };
  }
}
