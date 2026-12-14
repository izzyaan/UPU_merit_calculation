import 'package:flutter/material.dart';

class HeaderArtwork extends StatelessWidget {
  const HeaderArtwork({required this.scale});

  final double scale;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Stack(
      children: [
        Positioned(
          top: 0,
          left: 0,
          width: width,
          height: width * 189 / 390,
          child: Image.asset(
            'assets/images/upperWave1.png',
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          top: 130 * scale,
          right: 0,
          width: 50.5 * scale,
          height: 48 * scale,
          child: Image.asset(
            'assets/images/upperWave2.png',
            fit: BoxFit.fill,
          ),
        ),
      ],
    );
  }
}
