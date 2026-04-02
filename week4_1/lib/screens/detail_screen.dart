import 'package:flutter/material.dart';

import '../models/bakery_product.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({
    super.key,
    required this.product,
    required this.quantity,
    required this.selectedSize,
    required this.totalPrice,
    required this.isFavorite,
    required this.onBack,
    required this.onToggleFavorite,
    required this.onDecrease,
    required this.onIncrease,
    required this.onSizeChanged,
    required this.onAddToCart,
  });

  final BakeryProduct product;
  final int quantity;
  final String selectedSize;
  final double totalPrice;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onToggleFavorite;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;
  final ValueChanged<String> onSizeChanged;
  final VoidCallback onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0F0F0),
      child: AspectRatio(
        aspectRatio: 428 / 926,
        child: Stack(
          children: [
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFFFECEC9),
                    Colors.white,
                  ],
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(26, 16, 25, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: onBack,
                      child: const Row(
                        children: [
                          Icon(
                            Icons.arrow_back_ios_new,
                            size: 18,
                            color: Color(0xFFEC9E49),
                          ),
                          SizedBox(width: 4),
                          SizedBox(
                            width: 11,
                            child: Divider(
                              thickness: 3,
                              color: Color(0xFF8A8A8A),
                              height: 3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    GestureDetector(
                      onTap: onToggleFavorite,
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                            bottomLeft: Radius.circular(5),
                            bottomRight: Radius.circular(15),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x3F000000),
                              blurRadius: 4,
                              offset: Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: const Color(0xFFEC9E49),
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 91,
              left: 44,
              right: 44,
              child: Image.asset(
                product.detailImagePath,
                height: 344,
                fit: BoxFit.contain,
              ),
            ),
            Positioned(
              top: 384,
              left: 139,
              child: Container(
                width: 150,
                height: 51,
                decoration: const BoxDecoration(
                  color: Color(0xFFEC9E49),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                    bottomLeft: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x3F000000),
                      blurRadius: 4,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: IconButton(
                        onPressed: onDecrease,
                        icon: const Icon(Icons.remove, color: Colors.white),
                      ),
                    ),
                    Container(
                      width: 58,
                      height: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '$quantity',
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Expanded(
                      child: IconButton(
                        onPressed: onIncrease,
                        icon: const Icon(Icons.add, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 470,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _SizeChip(
                    label: 'S',
                    selected: selectedSize == 'S',
                    activeColor: const Color(0xFFFAE8D4),
                    onTap: () => onSizeChanged('S'),
                  ),
                  const SizedBox(width: 37),
                  _SizeChip(
                    label: 'M',
                    selected: selectedSize == 'M',
                    activeColor: const Color(0xFFFAE8D4),
                    onTap: () => onSizeChanged('M'),
                  ),
                  const SizedBox(width: 37),
                  _SizeChip(
                    label: 'L',
                    selected: selectedSize == 'L',
                    activeColor: const Color(0xFFFAE8D4),
                    onTap: () => onSizeChanged('L'),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: 370,
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0x3F000000),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      right: 0,
                      top: 80,
                      bottom: 0,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFFFECEC9),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(20),
                            topRight: Radius.circular(20),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(23, 11, 23, 27),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              _StatAsset(
                                assetPath: 'assets/images/icon_flame.png',
                                label: product.calories,
                              ),
                              _StatAsset(
                                assetPath: 'assets/images/icon_clock.png',
                                label: product.time,
                              ),
                              _StatAsset(
                                assetPath: 'assets/images/icon_weight.png',
                                label: product.weight,
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.only(top: 24),
                              child: Text.rich(
                                TextSpan(
                                  children: [
                                    const TextSpan(
                                      text: 'Description',
                                      style: TextStyle(
                                        color: Color(0xFF232323),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    TextSpan(
                                      text: ' : ${product.description}',
                                      style: const TextStyle(
                                        color: Color(0xFF232323),
                                        fontSize: 18,
                                        height: 1.35,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: onAddToCart,
                                child: Container(
                                  width: 167,
                                  height: 51,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFEC9E49),
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20),
                                      topRight: Radius.circular(20),
                                      bottomLeft: Radius.circular(20),
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x3F000000),
                                        blurRadius: 4,
                                        offset: Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  alignment: Alignment.center,
                                  child: const Text(
                                    'Add to cart',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                    ),
                                  ),
                                ),
                              ),
                              Container(
                                width: 167,
                                height: 51,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.54),
                                  borderRadius: const BorderRadius.only(
                                    topLeft: Radius.circular(20),
                                    topRight: Radius.circular(20),
                                    bottomLeft: Radius.circular(20),
                                  ),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '\$${totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    color: Color(0xFF232323),
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SizeChip extends StatelessWidget {
  const _SizeChip({
    required this.label,
    required this.selected,
    required this.activeColor,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color activeColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 58,
        height: 50,
        decoration: BoxDecoration(
          color: selected ? activeColor : const Color(0xFFDDE1EC),
          border: selected
              ? Border.all(
                  color: const Color(0xFFEC9E49),
                  width: 1.2,
                )
              : null,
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
        child: Text(
          label,
          style: TextStyle(
            color: selected ? const Color(0xFF232323) : Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _StatAsset extends StatelessWidget {
  const _StatAsset({
    required this.assetPath,
    required this.label,
  });

  final String assetPath;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          assetPath,
          width: 33,
          height: 33,
          fit: BoxFit.contain,
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
