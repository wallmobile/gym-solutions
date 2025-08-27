import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';



class ImageWithBorder extends StatelessWidget {
  final String imagePath;

  const ImageWithBorder({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SvgPicture.asset(imagePath, height: 30),
      ),
    );
  }
}
