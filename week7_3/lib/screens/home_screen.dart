import 'package:flutter/material.dart';

import '../models/meal.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_summary_bar.dart';
import '../widgets/meal_action_tile.dart';
import '../widgets/meal_card.dart';
import '../widgets/phone_frame.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.meals,
    required this.cartItemCount,
    required this.cartTotal,
    required this.onSelectMeal,
    required this.onAddMeal,
    required this.onOpenSummary,
  });

  final List<Meal> meals;
  final int cartItemCount;
  final double cartTotal;
  final ValueChanged<Meal> onSelectMeal;
  final ValueChanged<Meal> onAddMeal;
  final VoidCallback onOpenSummary;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedAction = 0;

  static const _actionIcons = [
    Icons.home_outlined,
    Icons.favorite_border_rounded,
    Icons.filter_alt_outlined,
    Icons.shopping_cart_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: Stack(
        children: [
          const Positioned(left: 0, top: 0, child: MockStatusBar(light: false)),
          const Positioned(left: 33, top: 87, child: _MenuGlyph()),
          Positioned(
            left: 30,
            top: 121,
            child: Row(
              children: [
                Text(
                  'Work Place',
                  style: AppTextStyles.poppins(
                    size: 24,
                    weight: FontWeight.w500,
                    color: AppColors.textPrimary.withValues(alpha: 0.90),
                    letterSpacing: 0.96,
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down_rounded,
                  color: AppColors.textPrimary.withValues(alpha: 0.85),
                  size: 24,
                ),
              ],
            ),
          ),
          Positioned(
            left: 30,
            top: 164,
            child: Text(
              'Choose your delicious meal',
              style: AppTextStyles.poppins(
                size: 16,
                weight: FontWeight.w400,
                color: AppColors.textSubtle.withValues(alpha: 0.65),
                letterSpacing: 0.64,
              ),
            ),
          ),
          Positioned(
            right: 27,
            top: 78,
            child: Icon(
              Icons.search_rounded,
              size: 35,
              color: AppColors.textPrimary.withValues(alpha: 0.82),
            ),
          ),
          Positioned(
            left: 30,
            top: 210,
            child: SizedBox(
              width: 316,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_actionIcons.length, (index) {
                  return MealActionTile(
                    icon: _actionIcons[index],
                    selected: _selectedAction == index,
                    showDot: index == 3 && widget.cartItemCount > 0,
                    onTap: () {
                      setState(() {
                        _selectedAction = index;
                      });
                    },
                  );
                }),
              ),
            ),
          ),
          Positioned(
            left: 30,
            top: 293,
            right: 29,
            child: SizedBox(
              height: 425,
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.meals.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 22,
                  mainAxisSpacing: 27,
                  mainAxisExtent: 199,
                ),
                itemBuilder: (context, index) {
                  final meal = widget.meals[index];
                  return MealCard(
                    meal: meal,
                    onTap: () => widget.onSelectMeal(meal),
                    onAdd: () => widget.onAddMeal(meal),
                  );
                },
              ),
            ),
          ),
          Positioned(
            left: 30,
            right: 33,
            bottom: 21,
            child: CartSummaryBar(
              itemCount: widget.cartItemCount,
              totalPrice: widget.cartTotal,
              onTap: widget.onOpenSummary,
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuGlyph extends StatelessWidget {
  const _MenuGlyph();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 26,
      height: 18,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          _MenuLine(width: 26),
          _MenuLine(width: 21),
          _MenuLine(width: 17),
        ],
      ),
    );
  }
}

class _MenuLine extends StatelessWidget {
  const _MenuLine({required this.width});

  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: 3,
      decoration: BoxDecoration(
        color: AppColors.textPrimary.withValues(alpha: 0.70),
        borderRadius: BorderRadius.circular(99),
      ),
    );
  }
}
