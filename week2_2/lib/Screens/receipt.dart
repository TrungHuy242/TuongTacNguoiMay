import 'dart:ui';

import 'package:flutter/material.dart';

import '../app_assets.dart';

class ReceiptScreen extends StatelessWidget {
  const ReceiptScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: SizedBox(
            width: 390,
            child: Stack(
              children: [
                SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 28),
                  child: _ReceiptBody(
                    onPreparationTap: () {
                      showDialog<void>(
                        context: context,
                        barrierColor: Colors.transparent,
                        builder: (_) => const ReceiptOverlayScreen(),
                      );
                    },
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: _CloseBubble(
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ReceiptBody extends StatelessWidget {
  const _ReceiptBody({this.onPreparationTap});

  final VoidCallback? onPreparationTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          AppAssets.featuredRecipe,
          width: 390,
          height: 259,
          fit: BoxFit.cover,
          alignment: Alignment.center,
        ),
        const SizedBox(height: 18),
        const _RatingRow(),
        const SizedBox(height: 8),
        const Text(
          'Prime Rib Roast',
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'The Prime Rib Roast is a classic and tender cut of beef taken\n'
            'from the rib primal cut. Learn how to make the perfect prime\n'
            'rib roast to serve your family and friends.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black, fontSize: 12, height: 1.35),
          ),
        ),
        const SizedBox(height: 14),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Text(
            'Check out What\'s Cooking America\'s award-winning Classic\n'
            'Prime Rib Roast recipe and photo tutorial to help you make the\n'
            'Perfect Prime Rib Roast.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.black, fontSize: 12, height: 1.35),
          ),
        ),
        const SizedBox(height: 10),
        const _RepeatGroupSection(),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Image.asset(
              AppAssets.shoppingText,
              width: 350,
              fit: BoxFit.contain,
              alignment: Alignment.centerLeft,
            ),
          ),
        ),
        const SizedBox(height: 42),
        _PreparationTrigger(onTap: onPreparationTap),
        const SizedBox(height: 16),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _preparationText,
              style: TextStyle(color: Colors.black, fontSize: 13, height: 1.35),
            ),
          ),
        ),
      ],
    );
  }
}

class _RepeatGroupSection extends StatelessWidget {
  const _RepeatGroupSection();

  @override
  Widget build(BuildContext context) {
    const burstText =
        'The Prime Rib Roast is a classic and tender cut of beef taken '
        'from the rib primal cut. Learn how to make the perfect prime '
        'rib roast to serve your family and friends.\n\n'
        'Check out What\'s Cooking America\'s award-winning Classic '
        'Prime Rib Roast recipe and photo tutorial to help you make the '
        'Perfect Prime Rib Roast.';

    return SizedBox(
      width: 390,
      height: 325,
      child: Stack(
        alignment: Alignment.center,
        children: [
          const Positioned(
            top: 14,
            left: 0,
            right: 0,
            child: ClipRect(
              child: SizedBox(
                height: 325,
                child: _RepeatBurst(text: burstText),
              ),
            ),
          ),
          const Positioned(
            top: 132,
            child: _SectionBadge(
              iconPath: AppAssets.shoppingIcon,
              label: 'SHOPPING LIST',
              iconPadding: 11,
            ),
          ),
        ],
      ),
    );
  }
}

class _RepeatBurst extends StatelessWidget {
  const _RepeatBurst({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        for (final angle in const <double>[0, 60, 120, 180, 240, 300])
          _BurstCopy(angleDegrees: angle, text: text),
      ],
    );
  }
}

class _BurstCopy extends StatelessWidget {
  const _BurstCopy({required this.angleDegrees, required this.text});

  final double angleDegrees;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Transform.rotate(
        angle: angleDegrees * 3.1415926535897932 / 180,
        child: Transform.translate(
          offset: const Offset(0, -104),
          child: SizedBox(
            width: 286,
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 11,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ReceiptOverlayScreen extends StatelessWidget {
  const ReceiptOverlayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: GestureDetector(
        onTap: () => Navigator.of(context).pop(),
        child: Center(
          child: SizedBox(
            width: 390,
            height: 844,
            child: Stack(
              children: [
                Positioned.fill(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      const SingleChildScrollView(
                        padding: EdgeInsets.only(bottom: 28),
                        child: _ReceiptBody(),
                      ),
                      BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(color: Colors.black.withOpacity(0.34)),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: _CloseBubble(onTap: () => Navigator.of(context).pop()),
                ),
                Positioned(
                  left: 70,
                  top: 300,
                  child: GestureDetector(
                    onTap: () {},
                    child: Container(
                      width: 250,
                      height: 244,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 16,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE4E4E4).withOpacity(0.95),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x33000000),
                            blurRadius: 28,
                            offset: Offset(0, 12),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          'Pour off all but 2 teaspoons fat in the roasting pan. The pan juices should be few but concentrated and caramelized. Place the roasting pan over two burners on high heat.\n\nAdd the water, scraping up all the browned bits on the bottom of the pan and stirring until they are incorporated.\n\nBoil the liquid until it reduces to 3/4 cup, approximately 3 to 4 minutes.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 13,
                            height: 1.35,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CloseBubble extends StatelessWidget {
  const _CloseBubble({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: const Color(0xCC2A2A2A),
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.close_rounded, color: Colors.white, size: 24),
      ),
    );
  }
}

class _PreparationTrigger extends StatelessWidget {
  const _PreparationTrigger({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: const _SectionBadge(
        iconPath: AppAssets.prepIcon,
        label: 'PREPARATION',
        iconPadding: 8,
        tintIcon: true,
      ),
    );
  }
}

class _SectionBadge extends StatelessWidget {
  const _SectionBadge({
    required this.iconPath,
    required this.label,
    required this.iconPadding,
    this.tintIcon = false,
  });

  final String iconPath;
  final String label;
  final double iconPadding;
  final bool tintIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 50,
          height: 50,
          decoration: const BoxDecoration(
            color: Color(0xFFED5A2B),
            shape: BoxShape.circle,
          ),
          child: Padding(
            padding: EdgeInsets.all(iconPadding),
            child: Image.asset(
              iconPath,
              fit: BoxFit.contain,
              color: tintIcon ? Colors.black : null,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _RatingRow extends StatelessWidget {
  const _RatingRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: const [
        _RatingStar(icon: Icons.star),
        SizedBox(width: 1),
        _RatingStar(icon: Icons.star),
        SizedBox(width: 1),
        _RatingStar(icon: Icons.star),
        SizedBox(width: 1),
        _RatingStar(icon: Icons.star),
        SizedBox(width: 1),
        _RatingStar(icon: Icons.star_half),
      ],
    );
  }
}

class _RatingStar extends StatelessWidget {
  const _RatingStar({required this.icon});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Icon(icon, size: 22, color: Colors.black);
  }
}

const String _preparationText =
    'Preheat oven to 350 degrees F. Let roast stand at room\n'
    'temperature for 1 hour.\n\n'
    'In a small saucepan over medium-high heat, boil\n'
    'balsamic vinegar until it reduces to 1/4 cup,\n'
    'approximately 3 minutes. Remove from heat and set\n'
    'aside.\n\n'
    'Finely mince the parsley. Mix together with the minced\n'
    'garlic, 1/4 teaspoon salt, and a generous amount of\n'
    'pepper. Using the tip of a sharp knife, bore 7 to 10\n'
    'narrow holes, each about 1 1/2" deep, in the rib roast.\n'
    'Fill the holes with the parsley-garlic mixture. Spread any\n'
    'remaining mixture over the surface of the roast.\n'
    'Sprinkle all sides of the meat with salt and pepper.';
