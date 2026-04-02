import 'package:flutter/material.dart';

import 'models/meal.dart';
import 'screens/home_screen.dart';
import 'screens/meal_detail_screen.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/add_to_cart_dialog.dart';
import 'widgets/phone_frame.dart';

enum FoodOrderingScreen { splash, home, detail }

class Week73App extends StatelessWidget {
  const Week73App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Week7_3',
      theme: AppTheme.lightTheme,
      home: const Week73PrototypePage(),
    );
  }
}

class Week73PrototypePage extends StatefulWidget {
  const Week73PrototypePage({super.key});

  @override
  State<Week73PrototypePage> createState() => _Week73PrototypePageState();
}

class _Week73PrototypePageState extends State<Week73PrototypePage> {
  static const List<Meal> _meals = [
    Meal(
      id: 'veg-salad',
      name: 'Veg Salad',
      price: 100,
      cardImagePath: 'assets/images/veg_salad_card.png',
      detailImagePath: 'assets/images/veg_salad_detail.png',
      description:
          'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sem nulla nisl donec',
      location: 'Lorem ipsum dolor sit',
      deliveryTime: '30 minutes',
      isFavorite: true,
    ),
    Meal(
      id: 'rice',
      name: 'Rice',
      price: 180,
      cardImagePath: 'assets/images/rice_card.png',
      description:
          'A bright bowl of seasoned rice with simple toppings and a light texture for an easy lunch.',
      location: 'Across the work place',
      deliveryTime: '25 minutes',
      mutedFavorite: true,
    ),
    Meal(
      id: 'fried-chicken',
      name: 'Fried Chicken',
      price: 150,
      cardImagePath: 'assets/images/fried_chicken_card.png',
      description:
          'Crispy fried chicken paired with a light bite and balanced seasoning for a filling combo.',
      location: 'Near the office lobby',
      deliveryTime: '35 minutes',
      badgeLabel: '10% Off',
      mutedFavorite: true,
      mutedAction: true,
    ),
    Meal(
      id: 'shawarma',
      name: 'Shawarma',
      price: 220,
      cardImagePath: 'assets/images/shawarma_card.png',
      description:
          'A bold, savory wrap-inspired plate with grilled layers and a rich evening flavor profile.',
      location: 'Corner takeaway station',
      deliveryTime: '28 minutes',
      isFavorite: true,
    ),
  ];

  FoodOrderingScreen _screen = FoodOrderingScreen.splash;
  Meal _selectedMeal = _meals.first;
  int _detailQuantity = 2;
  int _cartItemCount = 2;
  double _cartTotal = 200;

  double get _detailSubtotal => _selectedMeal.price * _detailQuantity;

  void _goToHome() {
    setState(() {
      _screen = FoodOrderingScreen.home;
    });
  }

  void _openMeal(Meal meal) {
    setState(() {
      _selectedMeal = meal;
      _detailQuantity = 2;
      _screen = FoodOrderingScreen.detail;
    });
  }

  void _goBackHome() {
    setState(() {
      _screen = FoodOrderingScreen.home;
    });
  }

  void _quickAdd(Meal meal) {
    setState(() {
      _cartItemCount += 1;
      _cartTotal += meal.price;
      _selectedMeal = meal;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
          content: Text('${meal.name} added to cart'),
        ),
      );
  }

  Future<void> _openAddToCartDialog() async {
    final quantity = await showDialog<int>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.30),
      builder: (_) {
        return AddToCartDialog(
          meal: _selectedMeal,
          initialQuantity: _detailQuantity,
        );
      },
    );

    if (!mounted || quantity == null) {
      return;
    }

    setState(() {
      _detailQuantity = quantity;
      _cartItemCount += quantity;
      _cartTotal += _selectedMeal.price * quantity;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
          content: Text('$quantity ${_selectedMeal.name} added to cart'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final child = switch (_screen) {
      FoodOrderingScreen.splash => SplashScreen(
        key: const ValueKey('splash'),
        onStart: _goToHome,
      ),
      FoodOrderingScreen.home => HomeScreen(
        key: const ValueKey('home'),
        meals: _meals,
        cartItemCount: _cartItemCount,
        cartTotal: _cartTotal,
        onSelectMeal: _openMeal,
        onAddMeal: _quickAdd,
        onOpenSummary: () => _openMeal(_selectedMeal),
      ),
      FoodOrderingScreen.detail => MealDetailScreen(
        key: ValueKey(_selectedMeal.id),
        meal: _selectedMeal,
        quantity: _detailQuantity,
        subtotal: _detailSubtotal,
        onBack: _goBackHome,
        onDecreaseQuantity: () {
          setState(() {
            if (_detailQuantity > 1) {
              _detailQuantity -= 1;
            }
          });
        },
        onIncreaseQuantity: () {
          setState(() {
            _detailQuantity += 1;
          });
        },
        onOpenAddDialog: _openAddToCartDialog,
      ),
    };

    return PhoneFrame(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        child: child,
      ),
    );
  }
}
