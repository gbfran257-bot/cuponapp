import 'package:flutter/material.dart';

import '../services/api_service.dart';

/// Colores de la pantalla (iguales a los del splash y login).
class _C {
  static const white = Colors.white;
  static const green = Color(0xFF1F6B3A);
  static const greenDark = Color(0xFF0F3D2E);
  static const greenLight = Color(0xFF8CC49A);
  static const greenMid = Color(0xFF4F9D69);
  static const orange = Color(0xFFF28C28);
  static const building = Color(0xFFF8E3BF);
  static const fieldBg = Color(0xFFF4F8F5);
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscure = true;
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  // ───────────────────────── LÓGICA (sin cambios) ─────────────────────────

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    try {
      await apiService.register(
        name: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text,
      );

      if (!mounted) return;

      // Después de registrarse, el usuario elige sus categorías
      // de cupones favoritas antes de llegar al home.
      Navigator.pushReplacementNamed(context, '/categorias');
    } on ApiException catch (e) {
      _showMsg(e.message);
    } catch (e) {
      _showMsg('ERROR: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  void _showMsg(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: _C.orange,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }

  // ───────────────────────────── DISEÑO ─────────────────────────────

  InputDecoration _decoration({
    required String label,
    required IconData icon,
    Widget? suffix,
  }) {
    OutlineInputBorder border(Color color, [double width = 1]) =>
        OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide(color: color, width: width),
        );

    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: _C.greenDark.withOpacity(0.65)),
      floatingLabelStyle: const TextStyle(
        color: _C.green,
        fontWeight: FontWeight.w600,
      ),
      prefixIcon: Icon(icon, color: _C.green),
      suffixIcon: suffix,
      filled: true,
      fillColor: _C.fieldBg,
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
      enabledBorder: border(_C.greenLight.withOpacity(0.5)),
      focusedBorder: border(_C.green, 1.8),
      errorBorder: border(_C.orange),
      focusedErrorBorder: border(_C.orange, 1.8),
      errorStyle: const TextStyle(color: _C.orange),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final keyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: _C.white,
      body: Stack(
        children: [
          // Ilustración inferior (se oculta cuando aparece el teclado)
          if (!keyboardOpen)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: size.height * 0.28,
              child: const CustomPaint(painter: _LandscapePainter()),
            ),

          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                24,
                12,
                24,
                keyboardOpen ? 24 : size.height * 0.16,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Botón atrás
                  Container(
                    decoration: BoxDecoration(
                      color: _C.fieldBg,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back, color: _C.greenDark),
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Logo + wordmark
                  const Center(child: _Logo()),
                  const SizedBox(height: 4),
                  const Center(child: _Wordmark()),
                  const SizedBox(height: 20),

                  // Títulos
                  const Text(
                    'Crea tu cuenta',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: _C.greenDark,
                      letterSpacing: -0.3,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Regístrate y empieza a capturar cupones cerca de ti.',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: _C.greenDark.withOpacity(0.75),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tarjeta del formulario
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _C.white,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: _C.greenLight.withOpacity(0.45),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: _C.greenDark.withOpacity(0.10),
                          blurRadius: 24,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          TextFormField(
                            controller: _nameCtrl,
                            cursorColor: _C.green,
                            textCapitalization: TextCapitalization.words,
                            decoration: _decoration(
                              label: 'Nombre completo',
                              icon: Icons.person_outline,
                            ),
                            validator: (v) =>
                                (v == null || v.trim().length < 3)
                                    ? 'Ingresa tu nombre'
                                    : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            cursorColor: _C.green,
                            decoration: _decoration(
                              label: 'Correo electrónico',
                              icon: Icons.mail_outline,
                            ),
                            validator: (v) => (v == null || !v.contains('@'))
                                ? 'Ingresa un correo válido'
                                : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _passCtrl,
                            obscureText: _obscure,
                            cursorColor: _C.green,
                            decoration: _decoration(
                              label: 'Contraseña',
                              icon: Icons.lock_outline,
                              suffix: IconButton(
                                icon: Icon(
                                  _obscure
                                      ? Icons.visibility_outlined
                                      : Icons.visibility_off_outlined,
                                  color: _C.greenMid,
                                ),
                                onPressed: () =>
                                    setState(() => _obscure = !_obscure),
                              ),
                            ),
                            validator: (v) => (v == null || v.length < 6)
                                ? 'Mínimo 6 caracteres'
                                : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _confirmCtrl,
                            obscureText: _obscure,
                            cursorColor: _C.green,
                            decoration: _decoration(
                              label: 'Confirmar contraseña',
                              icon: Icons.lock_outline,
                            ),
                            validator: (v) => (v != _passCtrl.text)
                                ? 'Las contraseñas no coinciden'
                                : null,
                          ),
                          const SizedBox(height: 24),
                          SizedBox(
                            height: 54,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _C.greenDark,
                                foregroundColor: Colors.white,
                                disabledBackgroundColor:
                                    _C.greenDark.withOpacity(0.6),
                                elevation: 4,
                                shadowColor: Colors.black38,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: _loading ? null : _submit,
                              child: _loading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.4,
                                        color: Colors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Crear cuenta',
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Ir a login
                  Center(
                    child: TextButton(
                      onPressed: () =>
                          Navigator.pushReplacementNamed(context, '/login'),
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 14.5,
                            color: _C.greenDark,
                            fontWeight: FontWeight.w500,
                          ),
                          children: [
                            TextSpan(text: '¿Ya tienes cuenta? '),
                            TextSpan(
                              text: 'Inicia sesión',
                              style: TextStyle(
                                color: _C.orange,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Logo (mismo asset que el splash).
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/prau.jpg',
      width: 100,
      height: 100,
      fit: BoxFit.contain,
      errorBuilder: (_, error, __) {
        debugPrint('Error cargando logo: $error');
        return Container(
          width: 84,
          height: 84,
          decoration: const BoxDecoration(
            color: _C.orange,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.pets, size: 42, color: Colors.white),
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
          TextSpan(text: 'Caza', style: TextStyle(color: _C.green)),
          TextSpan(text: 'Cupones', style: TextStyle(color: _C.orange)),
        ],
      ),
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w900,
        letterSpacing: -0.5,
      ),
    );
  }
}

/// Edificios suaves, árboles, colina y hojas (igual que en el splash).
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

    // Árboles claros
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

    // Fondo verde oscuro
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