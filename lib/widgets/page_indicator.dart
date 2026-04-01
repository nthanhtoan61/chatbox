import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class PageIndicator extends StatelessWidget {
  final int count;
  final int activeIndex;

  const PageIndicator({
    super.key,
    required this.count,
    required this.activeIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (index) {
        final bool isActive = index == activeIndex;
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 3),
          child: Container(
            width: isActive ? 10 : 8,
            height: isActive ? 10 : 8,
            decoration: BoxDecoration(
              color: isActive ? AppColors.primary : AppColors.grey,
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }
}
