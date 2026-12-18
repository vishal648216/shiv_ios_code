import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Stylised fake map used in the UI phase (real Mapbox/Map is wired
/// when the backend + map keys stage begins). Draws roads, a park
/// block and a dashed route so the screen feels alive.
class FakeMapPainter extends CustomPainter {
  final bool showRoute;
  FakeMapPainter({this.showRoute = true});

  @override
  void paint(Canvas canvas, Size size) {
    final bg = Paint()..color = const Color(0xFFF4EFE3);
    canvas.drawRect(Offset.zero & size, bg);

    final park = Paint()..color = const Color(0xFFD9EAD3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.62,
          size.height * 0.10,
          size.width * 0.32,
          size.height * 0.34,
        ),
        const Radius.circular(18),
      ),
      park,
    );
    final park2 = Paint()..color = const Color(0xFFE4DCC8);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          size.width * 0.05,
          size.height * 0.62,
          size.width * 0.26,
          size.height * 0.30,
        ),
        const Radius.circular(16),
      ),
      park2,
    );

    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 16
      ..strokeCap = StrokeCap.round;
    final roadEdge = Paint()
      ..color = const Color(0xFFD8C9A8)
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    void roadPath(Path p) {
      canvas.drawPath(p, roadEdge);
      canvas.drawPath(p, road);
    }

    roadPath(
      Path()
        ..moveTo(-10, size.height * 0.52)
        ..lineTo(size.width + 10, size.height * 0.44),
    );
    roadPath(
      Path()
        ..moveTo(size.width * 0.34, -10)
        ..lineTo(size.width * 0.42, size.height + 10),
    );
    roadPath(
      Path()
        ..moveTo(size.width * 0.78, -10)
        ..lineTo(size.width * 0.68, size.height + 10),
    );
    roadPath(
      Path()
        ..moveTo(-10, size.height * 0.86)
        ..lineTo(size.width + 10, size.height * 0.80),
    );

    // lane dashes
    final dash = Paint()
      ..color = const Color(0xFFF2C94C)
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    final dashPath = Path()
      ..moveTo(-10, size.height * 0.52)
      ..lineTo(size.width + 10, size.height * 0.44);
    canvas.drawPath(dashPath, dash);

    if (showRoute) {
      final route = Paint()
        ..color = AppColors.primary
        ..strokeWidth = 5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      final rp = Path()
        ..moveTo(size.width * 0.16, size.height * 0.80)
        ..quadraticBezierTo(
          size.width * 0.40,
          size.height * 0.42,
          size.width * 0.58,
          size.height * 0.52,
        )
        ..quadraticBezierTo(
          size.width * 0.72,
          size.height * 0.60,
          size.width * 0.80,
          size.height * 0.36,
        );
      canvas.drawPath(rp, route);

      void dot(Offset o, Color c) {
        canvas.drawCircle(o, 11, Paint()..color = Colors.white);
        canvas.drawCircle(o, 8, Paint()..color = c);
      }

      dot(Offset(size.width * 0.16, size.height * 0.80), AppColors.green);
      dot(Offset(size.width * 0.80, size.height * 0.36), AppColors.primary);
    }
  }

  @override
  bool shouldRepaint(covariant FakeMapPainter old) =>
      old.showRoute != showRoute;
}

/// Map surface with optional centre pin + zoom-style buttons.
class FakeMap extends StatelessWidget {
  final double height;
  final bool showPin;
  final bool showRoute;
  final Widget? topRight;
  const FakeMap({
    super.key,
    this.height = 240,
    this.showPin = true,
    this.showRoute = true,
    this.topRight,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(painter: FakeMapPainter(showRoute: showRoute)),
            ),
            if (showPin)
              Align(
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: AppGradients.primary,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                        boxShadow: AppShadows.primary,
                      ),
                      child: const Icon(
                        Icons.location_on_rounded,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    Container(
                      width: 46,
                      height: 10,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(99),
                      ),
                    ),
                  ],
                ),
              ),
            Positioned(
              right: 12,
              top: 12,
              child: Column(
                children: [
                  _zoomBtn(Icons.add),
                  const SizedBox(height: 8),
                  _zoomBtn(Icons.remove),
                ],
              ),
            ),
            if (topRight != null)
              Positioned(top: 12, left: 12, child: topRight!),
            const Positioned(
              right: 10,
              bottom: 8,
              child: Text(
                '© Mapbox • © OpenStreetMap',
                style: TextStyle(fontSize: 9, color: AppColors.muted),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _zoomBtn(IconData icon) => Container(
    width: 36,
    height: 36,
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(11),
      boxShadow: AppShadows.soft,
      border: Border.all(color: AppColors.border),
    ),
    child: Icon(icon, color: AppColors.ink, size: 19),
  );
}
