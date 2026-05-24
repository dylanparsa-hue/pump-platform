import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';

class ScannerOverlayScreen extends StatefulWidget {
  const ScannerOverlayScreen({super.key});
  @override
  State<ScannerOverlayScreen> createState() => _ScannerOverlayScreenState();
}

class _ScannerOverlayScreenState extends State<ScannerOverlayScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scanLine;
  bool _scanned = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _scanLine = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();
    final isBarcode = stats.scannerType == 'barcode';

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Container(color: const Color(0xCC000000)),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isBarcode ? 'BARCODE SCANNER' : 'QR SCANNER',
                  style: GoogleFonts.spaceGrotesk(fontSize: 12, fontWeight: FontWeight.w700,
                    color: Colors.white, letterSpacing: 1.2),
                ),
                const SizedBox(height: 8),
                Text(
                  isBarcode ? 'Point camera at product barcode' : 'Point camera at QR code',
                  style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3),
                ),
                const SizedBox(height: 32),

                SizedBox(
                  width: 260, height: isBarcode ? 140 : 260,
                  child: Stack(
                    children: [
                      CustomPaint(painter: _CornerPainter(color: AppColors.lime, isBarcode: isBarcode)),

                      AnimatedBuilder(
                        animation: _scanLine,
                        builder: (_, __) => Positioned(
                          top: _scanLine.value * (isBarcode ? 120 : 240),
                          left: 0, right: 0,
                          child: Container(
                            height: 2,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.transparent, AppColors.lime, Colors.transparent],
                              ),
                            ),
                          ),
                        ),
                      ),

                      Center(
                        child: Opacity(
                          opacity: 0.3,
                          child: isBarcode
                            ? const _BarcodeWidget(color: AppColors.lime)
                            : CustomPaint(painter: _QrMiniPainter(color: AppColors.lime),
                                child: const SizedBox(width: 140, height: 140)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                if (!_scanned)
                  GestureDetector(
                    onTap: () {
                      setState(() => _scanned = true);
                      Future.delayed(const Duration(milliseconds: 800), () {
                        if (isBarcode) {
                          stats.showToast('Product scanned: Whey Protein!');
                          stats.navigateTo('add-food');
                        } else {
                          stats.navigateTo('coins-wallet');
                        }
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: AppColors.lime.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(color: AppColors.lime),
                      ),
                      child: Text('Simulate Scan', style: GoogleFonts.spaceGrotesk(
                        fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.lime, letterSpacing: 0.6)),
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color: AppColors.success.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(99),
                      border: Border.all(color: AppColors.success),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.check_rounded, color: AppColors.success, size: 16),
                        const SizedBox(width: 8),
                        Text('Scanned!', style: GoogleFonts.spaceGrotesk(
                          fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.success)),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          // Close button
          SafeArea(
            child: Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: GestureDetector(
                  onTap: () => stats.navigateTo('nutrition'),
                  child: Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: const Icon(Icons.close, color: Colors.white, size: 18),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;
  final bool isBarcode;
  const _CornerPainter({required this.color, required this.isBarcode});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color..strokeWidth = 3..style = PaintingStyle.stroke..strokeCap = StrokeCap.round;
    const len = 24.0;
    final corners = [
      [Offset(0, len), Offset.zero, Offset(len, 0)],
      [Offset(size.width - len, 0), Offset(size.width, 0), Offset(size.width, len)],
      [Offset(size.width, size.height - len), Offset(size.width, size.height), Offset(size.width - len, size.height)],
      [Offset(len, size.height), Offset(0, size.height), Offset(0, size.height - len)],
    ];
    for (final c in corners) {
      final path = Path()..moveTo(c[0].dx, c[0].dy)..lineTo(c[1].dx, c[1].dy)..lineTo(c[2].dx, c[2].dy);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_CornerPainter old) => false;
}

class _BarcodeWidget extends StatelessWidget {
  final Color color;
  const _BarcodeWidget({required this.color});

  @override
  Widget build(BuildContext context) {
    final rng = Random(42);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(40, (i) {
        final w = rng.nextDouble() * 4 + 1;
        return Container(
          width: w, height: 80,
          margin: const EdgeInsets.only(right: 1),
          color: color,
        );
      }),
    );
  }
}

class _QrMiniPainter extends CustomPainter {
  final Color color;
  const _QrMiniPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rng = Random(123);
    final cell = size.width / 10;
    final paint = Paint()..color = color;
    for (int r = 0; r < 10; r++) {
      for (int c = 0; c < 10; c++) {
        if (rng.nextBool()) {
          canvas.drawRect(Rect.fromLTWH(c * cell, r * cell, cell * 0.8, cell * 0.8), paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(_QrMiniPainter old) => false;
}
