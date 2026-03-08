import 'package:flutter/material.dart';

import '../../core/theme/design_tokens.dart';

class BrandLockup extends StatelessWidget {
  const BrandLockup({
    super.key,
    this.compact = false,
    this.showTagline = false,
  });

  final bool compact;
  final bool showTagline;

  @override
  Widget build(BuildContext context) {
    final iconSize = compact ? 36.0 : 56.0;
    final titleStyle = compact
        ? Theme.of(context).textTheme.titleMedium
        : Theme.of(context).textTheme.headlineSmall;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _BrandMark(size: iconSize),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            RichText(
              text: TextSpan(
                style: titleStyle?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                ),
                children: [
                  const TextSpan(text: 'Smart'),
                  TextSpan(
                    text: ' Pantry',
                    style: titleStyle?.copyWith(
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            if (showTagline) ...[
              const SizedBox(height: 2),
              Text(
                'Household Food Intelligence',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.home_outlined,
            size: size,
            color: const Color(0xFF4C6572),
          ),
          Icon(
            Icons.lightbulb_outline_rounded,
            size: size * 0.56,
            color: const Color(0xFF4C6572),
          ),
          Positioned(
            right: size * 0.08,
            top: size * 0.05,
            child: Icon(
              Icons.trending_up_rounded,
              size: size * 0.22,
              color: const Color(0xFF4C6572),
            ),
          ),
        ],
      ),
    );
  }
}
