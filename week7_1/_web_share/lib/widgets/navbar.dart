import 'package:flutter/material.dart';

import '../models/app_data.dart';
import '../theme/app_thheme.dart';
import 'common_widgets.dart';

class TravlogNavbar extends StatelessWidget implements PreferredSizeWidget {
  const TravlogNavbar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(92);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isCompact = width < 1100;

    return Material(
      color: Colors.white.withValues(alpha: 0.94),
      elevation: 0,
      child: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: appMaxContentWidth),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                pageHorizontalPadding(width),
                18,
                pageHorizontalPadding(width),
                18,
              ),
              child: isCompact ? const _MobileNavbar() : const _DesktopNavbar(),
            ),
          ),
        ),
      ),
    );
  }
}

class _DesktopNavbar extends StatelessWidget {
  const _DesktopNavbar();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const AppLogo(),
        const Spacer(),
        ...AppData.navItems.map(
          (item) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Text(
              item,
              style: TextStyle(
                fontSize: 14,
                fontWeight: item == 'Home' ? FontWeight.w800 : FontWeight.w700,
                color: item == 'Home' ? AppColors.dark : AppColors.muted,
              ),
            ),
          ),
        ),
        const Spacer(),
        const AppPillButton(
          label: 'Log In',
          backgroundColor: Colors.white,
          foregroundColor: AppColors.darkSoft,
          outlined: true,
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
        const SizedBox(width: 12),
        const AppPillButton(
          label: 'Sign Up',
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        ),
      ],
    );
  }
}

class _MobileNavbar extends StatelessWidget {
  const _MobileNavbar();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tiny = constraints.maxWidth < 300;
        final narrow = constraints.maxWidth < 340;
        final compactLogo = constraints.maxWidth < 360;

        return Row(
          children: [
            const AppCircleIconButton(
              icon: Icons.menu_rounded,
              size: 44,
            ),
            const Spacer(),
            AppLogo(
              compact: true,
              showText: !compactLogo,
            ),
            const Spacer(),
            if (tiny)
              const AppCircleIconButton(
                icon: Icons.person_outline_rounded,
                size: 44,
                backgroundColor: AppColors.purple,
                iconColor: Colors.white,
                outlined: false,
              )
            else
              AppPillButton(
                label: narrow ? 'Join' : 'Sign Up',
                padding: EdgeInsets.symmetric(
                  horizontal: narrow ? 14 : 18,
                  vertical: 12,
                ),
                fontSize: narrow ? 12 : 13,
              ),
          ],
        );
      },
    );
  }
}
