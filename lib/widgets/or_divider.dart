import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.grey)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'Or',
            style: TextStyle(color: AppColors.textLight),
          ),
        ),
        const Expanded(child: Divider(color: AppColors.grey)),
      ],
    );
  }
}
