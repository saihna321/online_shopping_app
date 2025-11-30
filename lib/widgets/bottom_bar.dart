import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BottomBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final List<IconData> icons;

  const BottomBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    this.icons = const [
      FontAwesomeIcons.house,
      FontAwesomeIcons.search,
      FontAwesomeIcons.bagShopping,
      FontAwesomeIcons.user,
    ],
  });

  @override
  Widget build(BuildContext context) {
    const double triangleWidth = 60.0;
    const double triangleHeight = 13.0;

    return Container(
      color: const Color(0xFF282A2F),
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -triangleHeight / 2,
            left:
                MediaQuery.of(context).size.width /
                    icons.length *
                    selectedIndex +
                MediaQuery.of(context).size.width / icons.length / 2 -
                triangleWidth / 2,
            child: AnimatedOpacity(
              opacity: 1,
              duration: const Duration(milliseconds: 300),
              child: CustomPaint(
                size: const Size(triangleWidth, triangleHeight),
                painter: DownwardTrianglePainter(
                  color: Colors.white,
                  glow: true,
                ),
              ),
            ),
          ),
          SizedBox(height: 70),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(icons.length, (index) {
              final isSelected = selectedIndex == index;
              return GestureDetector(
                onTap: () => onTap(index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 30),
                    Icon(
                      icons[index],
                      size: 26,
                      color: isSelected ? Colors.white : Colors.grey,
                    ),
                    const SizedBox(height: 30),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class DownwardTrianglePainter extends CustomPainter {
  final Color color;
  final bool glow;

  DownwardTrianglePainter({required this.color, this.glow = false});

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();

    if (glow) {
      // Draw a blurred, semi-transparent glow behind the main triangle
      final glowPaint = Paint()
        ..color = color.withOpacity(0.45)
        ..style = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);

      canvas.drawPath(path, glowPaint);
    }

    // Draw the solid triangle on top (color parameter controls fill)
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawPath(path, fillPaint);
  }

  @override
  bool shouldRepaint(DownwardTrianglePainter oldDelegate) => true;
}
