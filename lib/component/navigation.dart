import 'package:flutter/material.dart';

class ConcaveContainer extends StatelessWidget {
  final double height;
  final Color color;

  const ConcaveContainer({
    super.key,
    this.height = 80,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _ConcaveClipper(),
      child: Container(
        height: height,
        color: color,
      ),
    );
  }
}

class _ConcaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final Path path = Path();
    final double w = size.width;
    final double h = size.height;
    final double dipWidth = 80;         // width of the concave dip
    final double dipDepth = 30;         // how deep the dip goes

    // Start bottom-left, go to top-left
    path.moveTo(0, h);
    path.lineTo(0, dipDepth);

    // Curve from left top edge down into dip
    path.quadraticBezierTo(
      w * 0.5 - dipWidth / 2, 0,       // control point
      w * 0.5 - dipWidth / 2, dipDepth,
    );

    // Dip bottom curve
    path.arcToPoint(
      Offset(w * 0.5 + dipWidth / 2, dipDepth),
      radius: Radius.circular(dipWidth / 2),
      clockwise: false,
    );

    // Curve back up to top edge
    path.quadraticBezierTo(
      w * 0.5 + dipWidth / 2, 0,       // control point
      w, dipDepth,
    );

    // Finish top-right to bottom-right
    path.lineTo(w, dipDepth);
    path.lineTo(w, h);

    // Close
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
