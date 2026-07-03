import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final IconData trailingIcon;
  final VoidCallback? onTrailingTap;

  const AppTopBar({
    super.key,
    required this.title,
    this.trailingIcon = Icons.person_outline,
    this.onTrailingTap,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: preferredSize.height,
        child: Row(
          children: [
            _StriqLogo(),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: AppTextStyles.heading,
              ),
            ),
            InkWell(
              onTap: onTrailingTap,
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Icon(trailingIcon, color: AppColors.textPrimary, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StriqLogo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.textPrimary.withValues(alpha: 0.5)),
        ),
        alignment: Alignment.center,
        child: const Icon(Icons.shield_outlined, size: 18, color: AppColors.textPrimary),
      ),
    );
  }
}
