import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../data/models/collection.dart';
import '../../../utils/color_hex.dart';
import 'icon_catalog.dart';

enum CardPattern { dots, stripes, grid }

class CollectionCard extends StatelessWidget {
  final CollectionModel collection;
  final VoidCallback? onTap;

  const CollectionCard({super.key, required this.collection, this.onTap});

  @override
  Widget build(BuildContext context) {
    final base =
        parseHexColor(collection.color) ??
        Theme.of(context).colorScheme.secondary.withOpacity(0.7);
    final iconData = iconFromName(collection.icon) ?? Icons.folder_outlined;

    // pick a pattern based on the id to add subtle variety
    final seed = collection.id.hashCode;
    final pattern = CardPattern.values[seed % CardPattern.values.length];

    final cardBg = Theme.of(context).cardColor;
    final bgA = Color.lerp(cardBg, base, 0.06)!;
    final bgB = Color.lerp(cardBg, base, 0.12)!;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Ink(
          width: 140,
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [bgA, bgB],
            ),
            border: Border.all(color: Theme.of(context).dividerColor),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              // subtle pattern layer
              Positioned.fill(
                child: CustomPaint(
                  painter: _CardPatternPainter(color: base, style: pattern),
                ),
              ),
              // soft corner highlight to add depth
              Positioned(
                top: -40,
                right: -40,
                child: Container(
                  width: 140,
                  height: 140,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withOpacity(0.08),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),
              // content
              Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // icon with subtle ring
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [
                            base.withOpacity(0.28),
                            base.withOpacity(0.12),
                          ],
                        ),
                      ),
                      child: Center(
                        child: Icon(iconData, size: 28, color: base),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      collection.name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Minimal, crisp patterns for a modern look.
class _CardPatternPainter extends CustomPainter {
  final Color color;
  final CardPattern style;

  _CardPatternPainter({required this.color, required this.style});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..isAntiAlias = true
      ..color = color.withOpacity(0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    switch (style) {
      case CardPattern.dots:
        _paintDots(canvas, size, color.withOpacity(0.14));
        break;
      case CardPattern.stripes:
        _paintStripes(canvas, size, paint);
        break;
      case CardPattern.grid:
        _paintGrid(canvas, size, paint);
        break;
    }

    // subtle inner border for definition
    final inner = Paint()
      ..color = Colors.white.withOpacity(0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final rrect = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(16),
    );
    canvas.drawRRect(rrect.deflate(0.5), inner);
  }

  void _paintDots(Canvas canvas, Size size, Color dotColor) {
    final paint = Paint()
      ..color = dotColor
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    const spacing = 14.0;
    const radius = 1.4;

    for (double y = spacing / 2; y < size.height; y += spacing) {
      for (double x = spacing / 2; x < size.width; x += spacing) {
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
    }
  }

  void _paintStripes(Canvas canvas, Size size, Paint paint) {
    const spacing = 12.0;
    const angle = -18 * math.pi / 180; // slight tilt
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.rotate(angle);
    canvas.translate(-size.width / 2, -size.height / 2);

    for (double x = -size.height; x < size.width + size.height; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    canvas.restore();
  }

  void _paintGrid(Canvas canvas, Size size, Paint paint) {
    const spacing = 16.0;
    // vertical lines
    for (double x = spacing; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    // horizontal lines
    for (double y = spacing; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _CardPatternPainter oldDelegate) {
    return oldDelegate.color != color || oldDelegate.style != style;
  }
}
