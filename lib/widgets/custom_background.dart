import 'package:flutter/material.dart';
import 'header_art_work.dart';
import 'bottom_art_work.dart';

class CustomBackground extends StatelessWidget {
  final Widget child;
  final bool isInputScreen;
  final bool showBottomWave;

  const CustomBackground({
    super.key,
    required this.child,
    this.isInputScreen = true,
    this.showBottomWave = false,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final scale = width / 390;

    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(
          color: Color(0xFFEADDFD),
        ),
        if (isInputScreen)
          Stack(
            children: [
              // Light purple wave (back layer)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  'assets/images/inputUpperWave1.png',
                  width: width,
                  height: 155 * scale,
                  fit: BoxFit.fill,
                ),
              ),

              // Dark purple wave (front layer)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: Image.asset(
                  'assets/images/inputUpperWave2.png',
                  width: width,
                  height: 155 * scale,
                  fit: BoxFit.fill,
                ),
              ),
            ],
          )
        else
          HeaderArtwork(scale: scale),
        if (!isInputScreen || showBottomWave) BottomArtwork(scale: scale),
        child,
      ],
    );
  }
}
