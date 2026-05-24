import 'dart:math';
import 'package:flutter/material.dart';

class ConfettiOverlay extends StatefulWidget {
  final Color primaryColor;
  final Color accentColor;
  const ConfettiOverlay({super.key, required this.primaryColor, required this.accentColor});
  @override
  State<ConfettiOverlay> createState() => _ConfettiOverlayState();
}

class _ConfettiOverlayState extends State<ConfettiOverlay> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late List<_Particle> _particles;
  final _rng = Random();

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat();
    _particles = List.generate(70, (_) => _Particle(_rng, widget.primaryColor, widget.accentColor));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => CustomPaint(
        painter: _ConfettiPainter(_particles, _ctrl.value),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _Particle {
  final double startX;
  final double drift;
  final double speed;
  final double size;
  final Color color;
  final double delay;
  final double rotation;

  _Particle(Random rng, Color primary, Color accent) :
    startX = rng.nextDouble(),
    drift = (rng.nextDouble() - 0.5) * 0.15,
    speed = 0.3 + rng.nextDouble() * 0.4,
    size = 4 + rng.nextDouble() * 8,
    color = _pickColor(rng, primary, accent),
    delay = rng.nextDouble(),
    rotation = rng.nextDouble() * pi * 2;

  static Color _pickColor(Random rng, Color primary, Color accent) {
    const extras = [Color(0xFFFF007F), Color(0xFF00FFCC), Color(0xFFFFCC00)];
    final all = [primary, accent, ...extras];
    return all[rng.nextInt(all.length)];
  }
}

class _ConfettiPainter extends CustomPainter {
  final List<_Particle> particles;
  final double t;
  _ConfettiPainter(this.particles, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final progress = ((t - p.delay + 1) % 1) * p.speed;
      if (progress <= 0) continue;
      final x = (p.startX + p.drift * progress) * size.width;
      final y = progress / p.speed * size.height * 1.2 - size.height * 0.1;
      final paint = Paint()..color = p.color.withOpacity(0.85);
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.rotation + progress * pi * 4);
      canvas.drawRect(Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.6), paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => true;
}
