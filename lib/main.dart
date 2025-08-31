import 'package:flutter/material.dart';

class SmoothTopNotchedContainer extends StatelessWidget {
  const SmoothTopNotchedContainer({
    super.key,
    this.width = 350,
    this.height = 80,
    this.borderRadius = 20,
    this.notchDepth = 32,
    this.notchWidth = 120, // now customizable
    this.color = Colors.blue,
    this.child,
  });

  final double width;
  final double height;
  final double borderRadius;
  final double notchDepth;
  final double notchWidth; // new param to control horizontal width
  final Color color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, height),
      painter: _SmoothNotchPainter(
        borderRadius: borderRadius,
        notchDepth: notchDepth,
        notchWidth: notchWidth,
        color: color,
      ),
      child: child,
    );
  }
}

class _SmoothNotchPainter extends CustomPainter {
  final double borderRadius;
  final double notchDepth;
  final double notchWidth;
  final Color color;

  _SmoothNotchPainter({
    required this.borderRadius,
    required this.notchDepth,
    required this.notchWidth,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    // Base rounded rectangle
    final rrect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Radius.circular(borderRadius),
    );
    final base = Path()..addRRect(rrect);

    // Notch dimensions
    final cx = size.width / 2;
    final notchHalfWidth = notchWidth / 2; // now customizable
    final controlOffset = notchDepth * 1.2; // smooth slope

    // Smooth notch path
    final notch = Path()
      ..moveTo(cx + notchHalfWidth, 0)
      ..cubicTo(
        cx + controlOffset,
        0,
        cx + controlOffset,
        notchDepth,
        cx,
        notchDepth,
      )
      ..cubicTo(
        cx - controlOffset,
        notchDepth,
        cx - controlOffset,
        0,
        cx - notchHalfWidth,
        0,
      )
      ..close();

    // Subtract notch from base
    final finalPath = Path.combine(PathOperation.difference, base, notch);

    canvas.drawPath(finalPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey.shade200,
        body: Center(
          child: SmoothTopNotchedContainer(
            width: 350,
            height: 80,
            borderRadius: 20,
            notchDepth: 32,
            notchWidth: 140,
            // wider notch
            color: Colors.blue,
            child: SizedBox(
              height: 70,
              child: Center(
                child: Text(
                  "Wider Smooth Notch",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
