import 'package:flutter/material.dart';
import 'package:simple_atomic_design/helpers/app_colors.dart';

class ImageAtom extends StatelessWidget {
  const ImageAtom({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, color: AppColors.secondary, height: 56, width: 56);
  }
}
