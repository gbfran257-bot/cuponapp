import 'package:flutter/material.dart';

import '../models/coupon.dart' show kCouponCategories;
import '../theme/caza_theme.dart';

class CategoriaCuponesScreen extends StatefulWidget {
  const CategoriaCuponesScreen({super.key});

  @override
  State<CategoriaCuponesScreen> createState() =>
      _CategoriaCuponesScreenState();
}

class _CategoriaCuponesScreenState extends State<CategoriaCuponesScreen> {
  final Set<String> categoriasSeleccionadas = {};

  // ───────────────────────── LÓGICA (sin cambios) ─────────────────────────

  void _continuar() {
    if (categoriasSeleccionadas.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona al menos una categoría')),
      );
      return;
    }

    final seleccion = categoriasSeleccionadas.toList();
    if (Navigator.canPop(context)) {
      // Se abrió desde "Por categoría" en HomeScreen: regresamos la
      // selección para que filtre la lista de cupones allá.
      Navigator.pop(context, seleccion);
    } else {
      // Se abrió como paso inicial del flujo (p. ej. justo después del
      // registro): no hay a dónde regresar, así que se continúa
      // directo a home.
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  // ───────────────────────────── DISEÑO ─────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: CazaTheme.of(context),
      child: Scaffold(
        backgroundColor: CazaColors.white,
        appBar: AppBar(title: const Text('Elige tus categorías')),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '¿Qué cupones te interesan?',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: CazaColors.greenDark,
                        letterSpacing: -0.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Selecciona las categorías para mostrarte los cupones que más te interesan.',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: CazaColors.greenDark.withOpacity(0.75),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: GridView.builder(
                        padding: const EdgeInsets.only(bottom: 20),
                        itemCount: kCouponCategories.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.8,
                        ),
                        itemBuilder: (context, index) {
                          final categoria = kCouponCategories[index];
                          final seleccionada =
                              categoriasSeleccionadas.contains(categoria);

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                if (seleccionada) {
                                  categoriasSeleccionadas.remove(categoria);
                                } else {
                                  categoriasSeleccionadas.add(categoria);
                                }
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 180),
                              decoration: BoxDecoration(
                                color: seleccionada
                                    ? CazaColors.green
                                    : CazaColors.fieldBg,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: seleccionada
                                      ? CazaColors.greenDark
                                      : CazaColors.greenLight
                                          .withOpacity(0.6),
                                  width: 2,
                                ),
                                boxShadow: seleccionada
                                    ? [
                                        BoxShadow(
                                          color: CazaColors.greenDark
                                              .withOpacity(0.25),
                                          blurRadius: 12,
                                          offset: const Offset(0, 5),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                      ),
                                      child: Text(
                                        categoria,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          color: seleccionada
                                              ? Colors.white
                                              : CazaColors.greenDark,
                                        ),
                                      ),
                                    ),
                                  ),
                                  if (seleccionada)
                                    const Positioned(
                                      top: 8,
                                      right: 8,
                                      child: CircleAvatar(
                                        radius: 10,
                                        backgroundColor: CazaColors.orange,
                                        child: Icon(
                                          Icons.check,
                                          size: 14,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Panel inferior verde oscuro (como el del splash)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              decoration: const BoxDecoration(
                color: CazaColors.greenDark,
                borderRadius: BorderRadius.vertical(top: Radius.circular(34)),
              ),
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      categoriasSeleccionadas.isEmpty
                          ? 'Aún no has elegido ninguna'
                          : '${categoriasSeleccionadas.length} '
                              '${categoriasSeleccionadas.length == 1 ? 'categoría seleccionada' : 'categorías seleccionadas'}',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: CazaColors.orange,
                          foregroundColor: Colors.white,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: _continuar,
                        child: const Text(
                          'Continuar',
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
          ],
        ),
      ),
    );
  }
}