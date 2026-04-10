import 'package:flutter/material.dart';

import '../app_assets.dart';
import 'receipt.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 390,
            height: 844,
            child: Stack(
              children: [
                const Positioned(
                  left: 20,
                  top: 20,
                  child: _TopIcon(assetPath: AppAssets.menuIcon),
                ),
                const Positioned(
                  left: 330,
                  top: 20,
                  child: _TopIcon(assetPath: AppAssets.searchIcon),
                ),
                Positioned(
                  left: 0,
                  top: 214,
                  child: _SideFoodCard(assetPath: AppAssets.sideDishLeft),
                ),
                Positioned(
                  left: 320,
                  top: 214,
                  child: _SideFoodCard(assetPath: AppAssets.sideDishRight),
                ),
                Positioned(
                  left: 70,
                  top: 194,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ReceiptScreen(),
                        ),
                      );
                    },
                    child: Container(
                      width: 230,
                      height: 250,
                      clipBehavior: Clip.antiAlias,
                      decoration: const BoxDecoration(),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.asset(
                            AppAssets.featuredRecipe,
                            fit: BoxFit.cover,
                            alignment: Alignment.center,
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: SizedBox(
                              width: 40,
                              height: 40,
                              child: Image.asset(
                                AppAssets.featuredRecipe,
                                fit: BoxFit.cover,
                                alignment: Alignment.topRight,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  left: 142,
                  top: 455,
                  child: _RatingRow(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TopIcon extends StatelessWidget {
  const _TopIcon({required this.assetPath});

  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      height: 40,
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Image.asset(assetPath, fit: BoxFit.contain),
      ),
    );
  }
}

class _SideFoodCard extends StatelessWidget {
  const _SideFoodCard({required this.assetPath});

  final String assetPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      height: 210,
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            assetPath,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ],
      ),
    );
  }
}

class _RatingRow extends StatelessWidget {
  const _RatingRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        _RatingStar(filled: true),
        SizedBox(width: 1),
        _RatingStar(filled: true),
        SizedBox(width: 1),
        _RatingStar(filled: true),
        SizedBox(width: 1),
        _RatingStar(filled: true),
        SizedBox(width: 1),
        _RatingStar(filled: false, half: true),
      ],
    );
  }
}

class _RatingStar extends StatelessWidget {
  const _RatingStar({required this.filled, this.half = false});

  final bool filled;
  final bool half;

  @override
  Widget build(BuildContext context) {
    return Icon(
      filled
          ? Icons.star
          : (half ? Icons.star_half : Icons.star_border),
      size: 18,
      color: const Color(0xFF111111),
    );
  }
}
