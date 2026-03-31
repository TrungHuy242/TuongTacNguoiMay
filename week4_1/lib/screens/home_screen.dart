import 'package:flutter/material.dart';

import '../models/bakery_product.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.selectedCategory,
    required this.products,
    required this.onQueryChanged,
    required this.onCategorySelected,
    required this.onOpenProduct,
  });

  final String selectedCategory;
  final List<BakeryProduct> products;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onCategorySelected;
  final ValueChanged<BakeryProduct> onOpenProduct;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0F0F0),
      child: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const _MenuIcon(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.shopping_cart_outlined),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Icon(Icons.location_on, size: 20, color: Color(0xFF232323)),
                  SizedBox(width: 8),
                  Text(
                    'Jakarta, Indonesia',
                    style: TextStyle(
                      color: Color(0xFF232323),
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 13),
              Container(
                width: double.infinity,
                height: 175,
                color: const Color(0xFFFAE8D4),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 10,
                      top: 37,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'What would your\nlike to eat?',
                            style: TextStyle(
                              color: Color(0xFF232323),
                              fontSize: 24,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Container(
                            width: 82,
                            height: 29,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEC9E49),
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x3F000000),
                                  blurRadius: 4,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            alignment: Alignment.center,
                            child: const Text(
                              'View menu',
                              style: TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 64,
                      top: 16,
                      child: Transform.rotate(
                        angle: 1.75,
                        child: Opacity(
                          opacity: 0.5,
                          child: Image.asset(
                            'assets/images/wheat.png',
                            width: 120,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 118,
                      top: 20,
                      child: Transform.rotate(
                        angle: 1.35,
                        child: Opacity(
                          opacity: 0.5,
                          child: Image.asset(
                            'assets/images/wheat.png',
                            width: 120,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: -18,
                      bottom: 30,
                      child: Image.asset(
                        'assets/images/home_banner.png',
                        width: 265,
                        height: 105,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 33),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x3F000000),
                            blurRadius: 10,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.centerLeft,
                      child: TextField(
                        onChanged: onQueryChanged,
                        decoration: const InputDecoration(
                          isCollapsed: true,
                          border: InputBorder.none,
                          hintText: 'Search here...',
                          hintStyle: TextStyle(
                            color: Color(0xFF949494),
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEC9E49),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(15),
                        topRight: Radius.circular(15),
                        bottomRight: Radius.circular(15),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x3F000000),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.search, color: Colors.black87),
                  ),
                ],
              ),
              const SizedBox(height: 37),
              const _SectionHeader(title: 'Discover by category'),
              const SizedBox(height: 26),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _CategoryChip(
                      assetPath: 'assets/images/category_slice.png',
                      selected: selectedCategory == 'slice',
                      onTap: () => onCategorySelected('slice'),
                    ),
                    const SizedBox(width: 24),
                    _CategoryChip(
                      assetPath: 'assets/images/category_muffin.png',
                      selected: selectedCategory == 'muffin',
                      onTap: () => onCategorySelected('muffin'),
                    ),
                    const SizedBox(width: 24),
                    _CategoryChip(
                      assetPath: 'assets/images/category_cake.png',
                      selected: selectedCategory == 'cake',
                      onTap: () => onCategorySelected('cake'),
                    ),
                    const SizedBox(width: 24),
                    _CategoryChip(
                      assetPath: 'assets/images/category_cookies.png',
                      selected: selectedCategory == 'cookies',
                      onTap: () => onCategorySelected('cookies'),
                    ),
                    const SizedBox(width: 24),
                    _CategoryChip(
                      assetPath: 'assets/images/category_donut.png',
                      selected: selectedCategory == 'donut',
                      onTap: () => onCategorySelected('donut'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 38),
              const _SectionHeader(title: 'Popular cake'),
              const SizedBox(height: 22),
              if (products.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(
                    child: Text(
                      'No cake found.',
                      style: TextStyle(color: Color(0xFF949494)),
                    ),
                  ),
                )
              else
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (var i = 0; i < products.length; i++) ...[
                      if (i > 0) const SizedBox(width: 22),
                      Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(top: i == 1 ? 39 : 0),
                          child: _ProductCard(
                            product: products[i],
                            onTap: () => onOpenProduct(products[i]),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuIcon extends StatelessWidget {
  const _MenuIcon();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        _MenuLine(),
        SizedBox(height: 4),
        _MenuLine(),
        SizedBox(height: 4),
        _MenuLine(),
      ],
    );
  }
}

class _MenuLine extends StatelessWidget {
  const _MenuLine();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 22,
      height: 3,
      decoration: BoxDecoration(
        color: const Color(0xFF232323),
        borderRadius: BorderRadius.circular(999),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF232323),
            fontSize: 20,
          ),
        ),
        Row(
          children: const [
            Text(
              'See all',
              style: TextStyle(
                color: Color(0xFFEC9E49),
                fontSize: 14,
              ),
            ),
            SizedBox(width: 4),
            Icon(Icons.arrow_right_alt, color: Color(0xFFEC9E49), size: 18),
          ],
        ),
      ],
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.assetPath,
    required this.selected,
    required this.onTap,
  });

  final String assetPath;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 65,
        height: 103,
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFEC9E49) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(30),
            topRight: const Radius.circular(30),
            bottomRight: const Radius.circular(30),
            bottomLeft: Radius.circular(selected ? 5 : 30),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x3F000000),
              blurRadius: 4,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: 53,
            height: 53,
            decoration: const BoxDecoration(
              color: Color(0xFFFAE8D4),
              shape: BoxShape.circle,
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Image.asset(assetPath),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.onTap,
  });

  final BakeryProduct product;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 237,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color(0x3F000000),
              blurRadius: 4,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              height: 103,
              decoration: BoxDecoration(
                color: product.cardColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
            ),
            Positioned(
              left: 14,
              right: 14,
              top: -48,
              child: Image.asset(
                product.cardImagePath,
                height: 154,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              left: 9,
              right: 9,
              bottom: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      color: Color(0xFF232323),
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    product.flavor,
                    style: const TextStyle(
                      color: Color(0xFF949494),
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          color: Color(0xFFEC9E49),
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Container(
                        width: 33,
                        height: 33,
                        decoration: const BoxDecoration(
                          color: Color(0xFFEC9E49),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(3),
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                        child: const Icon(Icons.add, color: Colors.white, size: 18),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

