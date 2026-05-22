// ============ REUSABLE CIRCLE WIDGET ============
// Create a new file: widgets/circle_decoration.dart

import 'package:flutter/material.dart';

class CircleDecoration extends StatelessWidget {
  final double size;
  final double top;
  final double left;
  final double opacity;
  final Widget? child;
  final Alignment? childAlignment;

  const CircleDecoration({
    super.key,
    required this.size,
    required this.top,
    required this.left,
    required this.opacity,
    this.child,
    this.childAlignment,
  });

  @override
  Widget build(BuildContext context) {
    // Convert opacity to hex value
    int opacityHex = (opacity * 255).toInt();
    
    return Positioned(
      top: top,
      left: left,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Color(0x33FF4E4E).withOpacity(opacity),
          shape: BoxShape.circle,
        ),
        child: child != null
            ? Align(
                alignment: childAlignment ?? Alignment.center,
                child: child,
              )
            : null,
      ),
    );
  }
}

// ============ SPECIFIC CIRCLE WIDGETS FOR YOUR DESIGN ============

// Large Circle Widget
class LargeCircle extends StatelessWidget {
  final double? top;
  final double? left;
  
  const LargeCircle({super.key, this.top, this.left});
  
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top ?? -50,
      left: left ?? -50,
      child: Container(
        width: 200,
        height: 200,
        decoration: const BoxDecoration(
          color: Color(0x33FF4E4E),
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

// Small Circle with Logo Widget
class SmallCircleWithLogo extends StatelessWidget {
  final double? top;
  final double? left;
  final double? logoWidth;
  final double? logoHeight;
  final Alignment? logoAlignment;
  
  const SmallCircleWithLogo({
    super.key, 
    this.top, 
    this.left,
    this.logoWidth,
    this.logoHeight,
    this.logoAlignment,
  });
  
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top ?? -15,
      left: left ?? -15,
      child: Container(
        width: 130,
        height: 130,
        decoration: const BoxDecoration(
          color: Color(0x80FF4E4E),
          shape: BoxShape.circle,
        ),
        child: Align(
          alignment: logoAlignment ?? const Alignment(0.3, 0.3),
          child: Image.asset(
            'assets/logo.png',
            width: logoWidth ?? 44,
            height: logoHeight ?? 57,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// Small Circle with Icon (for other pages)
class SmallCircleWithIcon extends StatelessWidget {
  final double? top;
  final double? left;
  final IconData icon;
  final double? iconSize;
  final Alignment? iconAlignment;
  
  const SmallCircleWithIcon({
    super.key, 
    this.top, 
    this.left,
    required this.icon,
    this.iconSize,
    this.iconAlignment,
  });
  
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top ?? -15,
      left: left ?? -15,
      child: Container(
        width: 130,
        height: 130,
        decoration: const BoxDecoration(
          color: Color(0x80FF4E4E),
          shape: BoxShape.circle,
        ),
        child: Align(
          alignment: iconAlignment ?? const Alignment(0.3, 0.3),
          child: Icon(
            icon,
            color: Colors.white,
            size: iconSize ?? 50,
          ),
        ),
      ),
    );
  }
}

// ============ COMPLETE CIRCLES WIDGET (Both circles together) ============
class TopLeftCircles extends StatelessWidget {
  final Widget? child; // Optional child for small circle (logo or icon)
  final bool isLogo; // true for logo, false for icon
  final IconData? icon; // if isLogo is false, provide icon
  
  const TopLeftCircles({
    super.key,
    this.child,
    this.isLogo = true,
    this.icon,
  });
  
  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // Large Circle
         Positioned(
          top: -50,
          left: -50,
          child: Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              color: Color(0x33FF4E4E),
              shape: BoxShape.circle,
            ),
          ),
        ),
        // Small Circle
        Positioned(
          top: -15,
          left: -15,
          child: Container(
            width: 130,
            height: 130,
            decoration: const BoxDecoration(
              color: Color(0x80FF4E4E),
              shape: BoxShape.circle,
            ),
            child: Align(
              alignment: const Alignment(0.3, 0.3),
              child: isLogo
                  ? Image.asset(
                      'assets/logo.png',
                      width: 44,
                      height: 57,
                      color: Colors.white,
                    )
                  : Icon(
                      icon ?? Icons.person,
                      color: Colors.white,
                      size: 50,
                    ),
            ),
          ),
        ),
      ],
    );
  }
}