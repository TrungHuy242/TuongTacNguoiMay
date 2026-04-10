class ArtWork {
  final String id;
  final String title;
  final String artist;
  final String category;
  final String imageUrl;
  final String description;
  final double price;
  final bool isFeatured;
  final int likes;

  const ArtWork({
    required this.id,
    required this.title,
    required this.artist,
    required this.category,
    required this.imageUrl,
    required this.description,
    required this.price,
    this.isFeatured = false,
    this.likes = 0,
  });
}

class Category {
  final String name;
  final String emoji;
  final int count;

  const Category({
    required this.name,
    required this.emoji,
    required this.count,
  });
}

class AppData {
  static const featuredPaintingAsset = 'assets/images/thao_chi_painting.png';

  static const categories = [
    Category(name: 'All', emoji: '🎨', count: 24),
    Category(name: 'Landscape', emoji: '🌿', count: 10),
    Category(name: 'Watercolor', emoji: '💧', count: 7),
    Category(name: 'Sketch', emoji: '✏️', count: 5),
    Category(name: 'Oil Paint', emoji: '🖌️', count: 2),
  ];

  static const artworks = [
    ArtWork(
      id: '1',
      title: 'Spring Meadow',
      artist: 'Thảo Chi',
      category: 'Watercolor',
      imageUrl: featuredPaintingAsset,
      description:
          'A peaceful meadow with daisies blooming beside a gentle stream.',
      price: 120,
      isFeatured: true,
      likes: 248,
    ),
    ArtWork(
      id: '2',
      title: 'Forest Path',
      artist: 'Minh Anh',
      category: 'Landscape',
      imageUrl: featuredPaintingAsset,
      description: 'Sunlight filtering through ancient trees on a quiet path.',
      price: 95,
      isFeatured: false,
      likes: 132,
    ),
    ArtWork(
      id: '3',
      title: 'Golden Butterfly',
      artist: 'Thảo Chi',
      category: 'Watercolor',
      imageUrl: featuredPaintingAsset,
      description: 'A golden butterfly resting delicately on white daisies.',
      price: 85,
      isFeatured: true,
      likes: 310,
    ),
    ArtWork(
      id: '4',
      title: 'River Reflection',
      artist: 'Hà Linh',
      category: 'Landscape',
      imageUrl: featuredPaintingAsset,
      description:
          'Trees reflected perfectly in the still waters of a forest river.',
      price: 140,
      isFeatured: false,
      likes: 198,
    ),
    ArtWork(
      id: '5',
      title: 'Blue Sky Dreams',
      artist: 'Minh Anh',
      category: 'Watercolor',
      imageUrl: featuredPaintingAsset,
      description:
          'Cotton clouds drifting lazily across a brilliant summer sky.',
      price: 75,
      isFeatured: false,
      likes: 87,
    ),
    ArtWork(
      id: '6',
      title: 'Oak & Daisy',
      artist: 'Thảo Chi',
      category: 'Oil Paint',
      imageUrl: featuredPaintingAsset,
      description:
          'The quiet strength of an ancient oak beside delicate wildflowers.',
      price: 220,
      isFeatured: true,
      likes: 412,
    ),
  ];

  static const stats = [
    {'num': '24', 'label': 'Artworks'},
    {'num': '8', 'label': 'Artists'},
    {'num': '1.2k', 'label': 'Followers'},
    {'num': '5★', 'label': 'Rating'},
  ];
}
