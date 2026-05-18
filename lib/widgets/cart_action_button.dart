import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class CartActionButton extends StatelessWidget {
  const CartActionButton({super.key, required this.onTap,required this.child});
  final void Function() onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.blackColor,
          ),
        ),
        child: child,
      ),
    );
  }
}
