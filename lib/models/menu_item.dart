class MenuItem {
  final String id;
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;
  final List<String> ingredients;
  final String cookingMethod;
  final double rating;
  final int reviewCount;
  final bool isPopular;
  final bool isVegetarian;
  final int preparationTime;

  MenuItem({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
    required this.ingredients,
    required this.cookingMethod,
    required this.rating,
    required this.reviewCount,
    this.isPopular = false,
    this.isVegetarian = false,
    required this.preparationTime,
  });

  MenuItem copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    List<String>? ingredients,
    String? cookingMethod,
    double? rating,
    int? reviewCount,
    bool? isPopular,
    bool? isVegetarian,
    int? preparationTime,
  }) {
    return MenuItem(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      ingredients: ingredients ?? this.ingredients,
      cookingMethod: cookingMethod ?? this.cookingMethod,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isPopular: isPopular ?? this.isPopular,
      isVegetarian: isVegetarian ?? this.isVegetarian,
      preparationTime: preparationTime ?? this.preparationTime,
    );
  }
}