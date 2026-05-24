import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class WeightChartPainter extends CustomPainter {
  final List<double> weights;
  final Color primaryColor;
  final Color accentColor;
  final double animProgress;

  WeightChartPainter({
    required this.weights,
    required this.primaryColor,
    required this.accentColor,
    required this.animProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (weights.isEmpty) return;

    final minW = weights.reduce(min) - 2;
    final maxW = weights.reduce(max) + 2;
    final range = maxW - minW;
    final step = size.width / (weights.length - 1);

    final pts = <Offset>[];
    for (int i = 0; i < weights.length; i++) {
      final x = i * step;
      final y = size.height - ((weights[i] - minW) / range) * size.height * 0.82 - size.height * 0.08;
      pts.add(Offset(x, y));
    }

    // Dashed subtle grid lines
    final dashPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.07)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    for (int i = 1; i < 4; i++) {
      final y = size.height * i / 4;
      _drawDashedLine(canvas, Offset(0, y), Offset(size.width, y), dashPaint, dashLength: 6, gap: 4);
    }

    // Clamp animation to visible points
    final visibleCount = (pts.length * animProgress).ceil().clamp(1, pts.length);
    final visiblePts = pts.sublist(0, visibleCount);

    // Build smooth cubic bezier path
    final path = Path()..moveTo(visiblePts.first.dx, visiblePts.first.dy);
    for (int i = 1; i < visiblePts.length; i++) {
      final prev = visiblePts[i - 1];
      final curr = visiblePts[i];
      final cpx = (prev.dx + curr.dx) / 2;
      path.cubicTo(cpx, prev.dy, cpx, curr.dy, curr.dx, curr.dy);
    }

    // Area fill: multi-stop gradient (primaryColor → violet → transparent)
    final areaPath = Path.from(path)
      ..lineTo(visiblePts.last.dx, size.height)
      ..lineTo(visiblePts.first.dx, size.height)
      ..close();
    final areaPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          primaryColor.withValues(alpha: 0.28),
          AppColors.violet.withValues(alpha: 0.12),
          primaryColor.withValues(alpha: 0),
        ],
        stops: const [0.0, 0.5, 1.0],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;
    canvas.drawPath(areaPath, areaPaint);

    // Crisp main line
    final linePaint = Paint()
      ..shader = LinearGradient(
        colors: [primaryColor, AppColors.cyan],
        begin: Alignment.centerLeft,
        end: Alignment.centerRight,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(path, linePaint);

    // Last point only — 1 blur call total (vs. 12 before)
    if (visiblePts.isNotEmpty) {
      final pt = visiblePts.last;
      final fullyDrawn = visibleCount >= pts.length;
      if (fullyDrawn) {
        canvas.drawCircle(pt, 14, Paint()
          ..color = accentColor.withValues(alpha: 0.14 * animProgress)
          ..style = PaintingStyle.fill);
        canvas.drawCircle(pt, 10, Paint()
          ..color = accentColor.withValues(alpha: 0.30 * animProgress)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1);
      }
      canvas.drawCircle(pt, 5.5, Paint()
        ..color = accentColor.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6));
      canvas.drawCircle(pt, 4.5, Paint()
        ..color = accentColor
        ..style = PaintingStyle.fill);
      canvas.drawCircle(pt, 4.5, Paint()
        ..color = Colors.black.withValues(alpha: 0.18)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2);
    }
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint,
      {double dashLength = 6, double gap = 4}) {
    final dx = end.dx - start.dx;
    final dy = end.dy - start.dy;
    final dist = sqrt(dx * dx + dy * dy);
    final steps = dist / (dashLength + gap);
    final ndx = dx / dist;
    final ndy = dy / dist;
    for (int i = 0; i < steps.floor(); i++) {
      final s = Offset(start.dx + ndx * i * (dashLength + gap), start.dy + ndy * i * (dashLength + gap));
      final e = Offset(s.dx + ndx * dashLength, s.dy + ndy * dashLength);
      canvas.drawLine(s, e, paint);
    }
  }

  @override
  bool shouldRepaint(WeightChartPainter old) =>
      old.animProgress != animProgress ||
      old.primaryColor != primaryColor ||
      old.accentColor != accentColor;
}

class AnimatedWeightChart extends StatefulWidget {
  final List<double> weights;
  final Color primaryColor;
  final Color accentColor;
  final double height;

  const AnimatedWeightChart({
    super.key,
    required this.weights,
    required this.primaryColor,
    required this.accentColor,
    this.height = 140,
  });

  @override
  State<AnimatedWeightChart> createState() => _AnimatedWeightChartState();
}

class _AnimatedWeightChartState extends State<AnimatedWeightChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) => CustomPaint(
          painter: WeightChartPainter(
            weights: widget.weights,
            primaryColor: widget.primaryColor,
            accentColor: widget.accentColor,
            animProgress: _anim.value,
          ),
          child: const SizedBox.expand(),
        ),
      ),
    );
  }
}

// ── Calorie Ring ─────────────────────────────────────────────────────────────

class AnimatedCalorieRing extends StatefulWidget {
  final double value;
  final Color primaryColor;
  final Color accentColor;
  final int remaining;
  final int goal;

  const AnimatedCalorieRing({
    super.key,
    required this.value,
    required this.primaryColor,
    required this.accentColor,
    required this.remaining,
    required this.goal,
  });

  @override
  State<AnimatedCalorieRing> createState() => _AnimatedCalorieRingState();
}

class _AnimatedCalorieRingState extends State<AnimatedCalorieRing>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800));
    _anim = Tween<double>(begin: 0, end: widget.value)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      height: 160,
      child: AnimatedBuilder(
        animation: _anim,
        builder: (_, __) => CustomPaint(
          painter: _RingPainter(
            value: _anim.value,
            primary: widget.primaryColor,
            accent: widget.accentColor,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.remaining.toLocaleString(),
                  style: AppTypography.numbers(22, color: Colors.white),
                ),
                Text(
                  'KCAL LEFT',
                  style: AppTypography.mono(8, color: AppColors.zinc500, weight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.zinc900,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Text(
                    'GOAL: ${widget.goal.toLocaleString()}',
                    style: AppTypography.mono(7.5, color: AppColors.zinc400, weight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension IntExt on int {
  String toLocaleString() {
    final s = toString();
    final result = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) result.write(',');
      result.write(s[i]);
    }
    return result.toString();
  }
}

class _RingPainter extends CustomPainter {
  final double value;
  final Color primary;
  final Color accent;
  _RingPainter({required this.value, required this.primary, required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = (size.width / 2) - 14;
    final center = Offset(cx, cy);
    final rect = Rect.fromCircle(center: center, radius: r);

    // Subtle track glow
    final trackGlowPaint = Paint()
      ..color = primary.withValues(alpha: 0.06)
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(center, r, trackGlowPaint);

    // Track
    final trackPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.07)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke;
    canvas.drawCircle(center, r, trackPaint);

    final sweep = value.clamp(0.0, 1.0) * 2 * pi;
    if (sweep <= 0) return;

    // Arc glow
    final arcGlowPaint = Paint()
      ..shader = SweepGradient(
        colors: [primary.withValues(alpha: 0.4), AppColors.cyan.withValues(alpha: 0.4), accent.withValues(alpha: 0.4)],
        stops: const [0.0, 0.5, 1.0],
        startAngle: -pi / 2,
        endAngle: -pi / 2 + 2 * pi,
      ).createShader(rect)
      ..strokeWidth = 18
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawArc(rect, -pi / 2, sweep, false, arcGlowPaint);

    // Crisp arc
    final arcPaint = Paint()
      ..shader = SweepGradient(
        colors: [primary, AppColors.cyan, accent],
        stops: const [0.0, 0.5, 1.0],
        startAngle: -pi / 2,
        endAngle: -pi / 2 + 2 * pi,
      ).createShader(rect)
      ..strokeWidth = 10
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, -pi / 2, sweep, false, arcPaint);

    // Bright tip dot at arc end
    final tipAngle = -pi / 2 + sweep;
    final tipX = cx + r * cos(tipAngle);
    final tipY = cy + r * sin(tipAngle);
    final tipGlow = Paint()
      ..color = accent.withValues(alpha: 0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawCircle(Offset(tipX, tipY), 7, tipGlow);
    canvas.drawCircle(Offset(tipX, tipY), 5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.primary != primary || old.accent != accent;
}
