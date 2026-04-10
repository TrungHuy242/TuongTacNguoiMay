import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'common_widgets.dart';

class NatureNavbar extends StatelessWidget implements PreferredSizeWidget {
  const NatureNavbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(68);

  @override
  Widget build(BuildContext context) {
    final isNarrow = MediaQuery.of(context).size.width < 1100;

    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      scrolledUnderElevation: 1,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withAlphaValue(0.06),
      toolbarHeight: 68,
      titleSpacing: 0,
      title: Padding(
        padding: EdgeInsets.symmetric(horizontal: isNarrow ? 20 : 60),
        child: Row(
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.green,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Text('🌿', style: TextStyle(fontSize: 18)),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'NatureArt',
                  style: AppTextStyles.heading(size: 20, color: AppColors.green),
                ),
              ],
            ),
            const Spacer(),
            if (!isNarrow) ...[
              const _NavLink('Gallery'),
              const _NavLink('Artists'),
              const _NavLink('About'),
              const SizedBox(width: 24),
            ],
            NatureButton(
              label: 'Explore',
              bg: AppColors.green,
              icon: Icons.eco_outlined,
            ),
            if (isNarrow) ...[
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.menu_rounded, color: AppColors.dark),
                onPressed: () {},
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  final String label;

  const _NavLink(this.label);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Text(
        label,
        style: AppTextStyles.subHeading(size: 14, color: AppColors.textMuted),
      ),
    );
  }
}
