import 'package:flutter/material.dart';

import 'models/bakery_product.dart';
import 'screens/detail_screen.dart';
import 'screens/home_screen.dart';
import 'screens/welcome_screen.dart';

enum BakeryScreen { welcome, home, detail }

class BakeryPrototypeApp extends StatelessWidget {
  const BakeryPrototypeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bakery Prototype',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF0F0F0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFEC9E49),
        ),
      ),
      home: const BakeryPrototypePage(),
    );
  }
}

class BakeryPrototypePage extends StatefulWidget {
  const BakeryPrototypePage({super.key});

  @override
  State<BakeryPrototypePage> createState() => _BakeryPrototypePageState();
}

class _BakeryPrototypePageState extends State<BakeryPrototypePage> {
  static const _softPink = Color(0xFFFECEC9);
  static const _softLilac = Color(0xFFF3E4FE);

  final List<BakeryProduct> _products = const [
    BakeryProduct(
      id: 'special-wedding',
      name: 'Special wedding cake',
      flavor: 'Flawor : Creamy',
      price: 34.21,
      calories: '165 cal',
      time: '50 - 60 min',
      weight: '1.8 kg',
      description:
          'Wedding cake is a layered cake finished with creamy frosting, floral decoration, and a soft elegant texture for special moments.',
      cardImagePath: 'assets/images/product_wedding.png',
      detailImagePath: 'assets/images/product_wedding.png',
      cardColor: _softLilac,
    ),
    BakeryProduct(
      id: 'birthday-cake',
      name: 'Birthday cake',
      flavor: 'Flawor : Strawberry',
      price: 39.21,
      calories: '189 cal',
      time: '40 - 50 min',
      weight: '1.5 kg',
      description:
          'Strawberry cake is a cake that uses Strawberry as a primary indgredient. Strawberries may be used in the cake batter, atop cakes and in a strawberry cake’s frosting.',
      cardImagePath: 'assets/images/product_birthday.png',
      detailImagePath: 'assets/images/detail_cake.png',
      cardColor: _softPink,
    ),
  ];

  BakeryScreen _screen = BakeryScreen.welcome;
  BakeryProduct? _selectedProduct;
  String _selectedCategory = 'slice';
  String _selectedSize = 'L';
  int _quantity = 1;
  String _query = '';
  bool _favorite = true;

  @override
  void initState() {
    super.initState();
    final requestedScreen = Uri.base.queryParameters['screen'];

    switch (requestedScreen) {
      case 'home':
        _screen = BakeryScreen.home;
        break;
      case 'detail':
        _screen = BakeryScreen.detail;
        _selectedProduct = _products.last;
        break;
      default:
        _screen = BakeryScreen.welcome;
    }
  }

  BakeryProduct get _detailProduct => _selectedProduct ?? _products.last;

  List<BakeryProduct> get _filteredProducts {
    final normalized = _query.trim().toLowerCase();
    if (normalized.isEmpty) {
      return _products;
    }

    return _products.where((product) {
      return product.name.toLowerCase().contains(normalized) ||
          product.flavor.toLowerCase().contains(normalized) ||
          product.description.toLowerCase().contains(normalized);
    }).toList();
  }

  double get _detailPrice {
    const offsets = {'S': -4.0, 'M': -1.5, 'L': 0.0};
    return (_detailProduct.price + (offsets[_selectedSize] ?? 0)) * _quantity;
  }

  void _goToHome() {
    setState(() {
      _screen = BakeryScreen.home;
    });
  }

  void _openDetail(BakeryProduct product) {
    setState(() {
      _selectedProduct = product;
      _quantity = 1;
      _selectedSize = 'L';
      _screen = BakeryScreen.detail;
    });
  }

  void _goBackToHome() {
    setState(() {
      _screen = BakeryScreen.home;
    });
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final frameWidth = width > 428 ? 428.0 : width;

    Widget child;
    switch (_screen) {
      case BakeryScreen.welcome:
        child = WelcomeScreen(
          key: const ValueKey('welcome'),
          onSkip: _goToHome,
          onGo: _goToHome,
        );
        break;
      case BakeryScreen.home:
        child = HomeScreen(
          key: const ValueKey('home'),
          selectedCategory: _selectedCategory,
          products: _filteredProducts,
          onQueryChanged: (value) {
            setState(() {
              _query = value;
            });
          },
          onCategorySelected: (value) {
            setState(() {
              _selectedCategory = value;
            });
          },
          onOpenProduct: _openDetail,
        );
        break;
      case BakeryScreen.detail:
        child = DetailScreen(
          key: const ValueKey('detail'),
          product: _detailProduct,
          quantity: _quantity,
          selectedSize: _selectedSize,
          totalPrice: _detailPrice,
          isFavorite: _favorite,
          onBack: _goBackToHome,
          onToggleFavorite: () {
            setState(() {
              _favorite = !_favorite;
            });
          },
          onDecrease: () {
            setState(() {
              if (_quantity > 1) {
                _quantity -= 1;
              }
            });
          },
          onIncrease: () {
            setState(() {
              _quantity += 1;
            });
          },
          onSizeChanged: (value) {
            setState(() {
              _selectedSize = value;
            });
          },
          onAddToCart: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('${_detailProduct.name} added to cart'),
              ),
            );
          },
        );
        break;
    }

    return Scaffold(
      body: Center(
        child: SizedBox(
          width: frameWidth,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: child,
          ),
        ),
      ),
    );
  }
}
