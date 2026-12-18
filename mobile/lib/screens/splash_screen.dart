import 'package:flutter/material.dart';

/// Colores de la pantalla (puedes moverlos a tu AppColors).
class _C {
  static const white = Colors.white;
  static const green = Color(0xFF1F6B3A);
  static const greenDark = Color(0xFF0F3D2E);
  static const greenLight = Color(0xFF8CC49A);
  static const greenMid = Color(0xFF4F9D69);
  static const orange = Color(0xFFF28C28);
  static const building = Color(0xFFF8E3BF);
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _C.white,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: _C.white,
        child: Stack(
          children: [
            // Ilustración inferior (edificios + árboles)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: MediaQuery.of(context).size.height * 0.45,
              child: const CustomPaint(painter: _LandscapePainter()),
            ),

            // Contenido principal
            SafeArea(
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  const _Logo(),
                  const SizedBox(height: 8),
                  const _Wordmark(),
                  const SizedBox(height: 6),
                  Text(
                    'Descubre. Captura. Disfruta.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: _C.greenDark.withOpacity(0.85),
                      letterSpacing: 0.3,
                    ),
                  ),
                  const Spacer(flex: 5),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _C.greenDark,
                          foregroundColor: Colors.white,
                          elevation: 4,
                          shadowColor: Colors.black38,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () =>
                            Navigator.pushNamed(context, '/register'),
                        child: const Text(
                          'Comenzar',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/login'),
                    child: const Text(
                      'Ya tengo una cuenta',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Logo en JPG. Guarda tu imagen en assets/images/mi_logo.jpg
/// y regístrala en pubspec.yaml.
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/prau.jpg',
      width: 170,
      height: 170,
      fit: BoxFit.contain,
      errorBuilder: (_, error, __) {
        debugPrint('Error cargando logo: $error');
        return Container(
          width: 140,
          height: 140,
          decoration: const BoxDecoration(
            color: _C.orange,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.pets, size: 70, color: Colors.white),
        );
      },
    );
  }
}

/// "Caza" en verde + "Cupones" en naranja.
class _Wordmark extends StatelessWidget {
  const _Wordmark();

  @override
  Widget build(BuildContext context) {
    return const Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Caza',
            style: TextStyle(color: _C.green),
          ),
          TextSpan(
            text: 'Cupones',
            style: TextStyle(color: _C.orange),
          ),
        ],
      ),
      style: TextStyle(
        fontSize: 42,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.5,
      ),
    );
  }
}

/// Dibuja edificios suaves, árboles y hojas oscuras en las esquinas,
/// con un bloque verde oscuro al fondo donde va el botón.
class _LandscapePainter extends CustomPainter {
  const _LandscapePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Edificios al fondo
    final buildingPaint = Paint()..color = _C.building.withOpacity(0.85);
    void building(double x, double bw, double bh) {
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(x, h * 0.55 - bh, bw, bh + h),
          topLeft: Radius.circular(bw / 2),
          topRight: Radius.circular(bw / 2),
        ),
        buildingPaint,
      );
    }

    building(w * 0.30, w * 0.12, h * 0.28);
    building(w * 0.50, w * 0.10, h * 0.20);
    building(w * 0.66, w * 0.13, h * 0.34);

    // Árboles claros (círculos superpuestos)
    final lightTree = Paint()..color = _C.greenLight.withOpacity(0.55);
    void tree(double cx, double cy, double r, Paint p) {
      canvas.drawCircle(Offset(cx, cy), r, p);
      canvas.drawCircle(Offset(cx - r * 0.7, cy + r * 0.5), r * 0.7, p);
      canvas.drawCircle(Offset(cx + r * 0.7, cy + r * 0.5), r * 0.7, p);
    }

    tree(w * 0.12, h * 0.42, w * 0.10, lightTree);
    tree(w * 0.88, h * 0.40, w * 0.11, lightTree);
    tree(w * 0.22, h * 0.55, w * 0.08, lightTree);
    tree(w * 0.78, h * 0.55, w * 0.08, lightTree);

    // Colina media
    final hill = Paint()..color = _C.greenMid.withOpacity(0.7);
    final hillPath = Path()
      ..moveTo(0, h * 0.72)
      ..quadraticBezierTo(w * 0.5, h * 0.55, w, h * 0.72)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(hillPath, hill);

    // Fondo verde oscuro (zona del botón)
    final dark = Paint()..color = _C.greenDark;
    final darkPath = Path()
      ..moveTo(0, h * 0.78)
      ..quadraticBezierTo(w * 0.5, h * 0.66, w, h * 0.78)
      ..lineTo(w, h)
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(darkPath, dark);

    // Hojas grandes en las esquinas
    final leaf = Paint()..color = _C.green;
    void leafShape(double cx, double cy, double lw, double lh, double angle) {
      canvas.save();
      canvas.translate(cx, cy);
      canvas.rotate(angle);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: lw, height: lh),
        leaf,
      );
      canvas.restore();
    }

    leafShape(w * 0.02, h * 0.62, w * 0.16, h * 0.34, -0.3);
    leafShape(w * 0.10, h * 0.75, w * 0.12, h * 0.26, 0.4);
    leafShape(w * 0.98, h * 0.66, w * 0.16, h * 0.34, 0.3);
    leafShape(w * 0.90, h * 0.78, w * 0.12, h * 0.24, -0.4);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
