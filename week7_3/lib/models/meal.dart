class Meal {
  const Meal({
    required this.id,
    required this.name,
    required this.price,
    required this.cardImagePath,
    required this.description,
    required this.location,
    required this.deliveryTime,
    this.detailImagePath,
    this.isFavorite = false,
    this.mutedFavorite = false,
    this.mutedAction = false,
    this.badgeLabel,
  });

  final String id;
  final String name;
  final double price;
  final String cardImagePath;
  final String? detailImagePath;
  final String description;
  final String location;
  final String deliveryTime;
  final bool isFavorite;
  final bool mutedFavorite;
  final bool mutedAction;
  final String? badgeLabel;

  String get resolvedDetailImagePath => detailImagePath ?? cardImagePath;
}
