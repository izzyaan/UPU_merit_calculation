import 'package:flutter/material.dart';

class BottomArtwork extends StatelessWidget {
  const BottomArtwork({
    super.key,
    required this.scale,
  });

  final double scale;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Stack(
      children: [
        Positioned(
          bottom: 0,
          left: 0,
          width: width,
          height: 85 * scale,
          child: Image.asset(
            'assets/images/bottomWave1.png',
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          width: width,
          height: 85 * scale,
          child: Image.asset(
            'assets/images/bottomWave2.png',
            fit: BoxFit.fill,
          ),
        ),
        Positioned(
          bottom: 0,
          right: 0,
          width: 202 * scale,
          height: 99 * scale,
          child: Image.asset(
            'assets/images/bottomWave3.png',
            fit: BoxFit.fill,
          ),
        ),
      ],
    );
  }
}
