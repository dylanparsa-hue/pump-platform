import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../theme/app_theme.dart';

// Liquid glassmorphism card with real BackdropFilter blur
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final Color? borderColor;
  final Color? background;
  final double elevation;
  final double blur;
  final Gradient? gradient;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.borderColor,
    this.background,
    this.elevation = 0,
    this.blur = 24,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? BorderRadius.circular(20);
    return ClipRRect(
      borderRadius: br,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: gradient ?? LinearGradient(
              colors: [
                background ?? AppColors.bg2,
                background != null
                    ? Color.lerp(background!, AppColors.bg3, 0.5)!
                    : AppColors.bg2,
                background != null
                    ? Color.lerp(background!, AppColors.bg1, 0.3)!
                    : AppColors.bg1,
              ],
              stops: const [0, 0.5, 1],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: br,
            border: Border.all(
              color: borderColor ?? AppColors.hairline,
              width: 1,
            ),
            boxShadow: [
              if (elevation > 0)
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: elevation * 5,
                  offset: Offset(0, elevation),
                ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: child,
        ),
      ),
    );
  }
}

class CyberBadge extends StatelessWidget {
  final String text;
  final Color color;
  final double fontSize;

  const CyberBadge(this.text, {super.key, required this.color, this.fontSize = 9});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: color.withValues(alpha: 0.3)),
          ),
          child: Text(text.toUpperCase(), style: AppTypography.mono(fontSize, color: color, weight: FontWeight.w700)),
        ),
      ),
    );
  }
}

class GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final Color startColor;
  final Color endColor;
  final double height;
  final double? width;
  final Widget? leading;

  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.startColor,
    required this.endColor,
    this.height = 52,
    this.width,
    this.leading,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 120));
    _scale = Tween<double>(begin: 1.0, end: 0.96).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOut),
    );
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) => Transform.scale(scale: _scale.value, child: child),
        child: Container(
          height: widget.height,
          width: widget.width ?? double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [widget.startColor, widget.endColor],
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
            ),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: widget.endColor.withValues(alpha: 0.25),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.leading != null) ...[widget.leading!, const SizedBox(width: 8)],
              Text(widget.label, style: AppTypography.display(13, color: Colors.black)),
            ],
          ),
        ),
      ),
    );
  }
}

class NetImage extends StatelessWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final BorderRadius? borderRadius;

  const NetImage(this.url, {super.key, this.fit = BoxFit.cover, this.width, this.height, this.borderRadius});

  @override
  Widget build(BuildContext context) {
    Widget img = CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      width: width,
      height: height,
      placeholder: (_, __) => Container(
        color: AppColors.zinc900,
        child: const Center(child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 1.5, color: AppColors.zinc700))),
      ),
      errorWidget: (_, __, ___) => Container(color: AppColors.zinc800, child: const Icon(Icons.fitness_center, color: AppColors.zinc600)),
    );
    if (borderRadius != null) return ClipRRect(borderRadius: borderRadius!, child: img);
    return img;
  }
}

class CoinBadge extends StatelessWidget {
  final int amount;
  final String coinName;
  final double size;

  const CoinBadge({super.key, required this.amount, required this.coinName, this.size = 12});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size + 4, height: size + 4,
          decoration: const BoxDecoration(color: AppColors.yellow, shape: BoxShape.circle),
          child: Center(child: Text('P', style: AppTypography.body(size - 2, color: Colors.black, weight: FontWeight.w900))),
        ),
        const SizedBox(width: 4),
        Text('$amount', style: AppTypography.mono(size, color: AppColors.yellow, weight: FontWeight.w700)),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onAction;

  const SectionHeader(this.title, {super.key, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title.toUpperCase(), style: AppTypography.mono(10, color: AppColors.zinc400, weight: FontWeight.w700)),
        if (action != null)
          GestureDetector(
            onTap: onAction,
            child: Row(children: [
              Text(action!, style: AppTypography.mono(10, color: AppColors.neonLime, weight: FontWeight.w700)),
              const Icon(Icons.chevron_right, size: 12, color: AppColors.neonLime),
            ]),
          ),
      ],
    );
  }
}

class BackHeader extends StatelessWidget {
  final String title;
  final VoidCallback onBack;
  final Widget? trailing;

  const BackHeader({super.key, required this.title, required this.onBack, this.trailing});

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.bg2.withValues(alpha: 0.92),
            border: const Border(bottom: BorderSide(color: AppColors.hairline)),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: onBack,
                child: Row(children: [
                  const Icon(Icons.chevron_left, color: AppColors.zinc400, size: 18),
                  Text('Back', style: AppTypography.mono(10, color: AppColors.zinc400, weight: FontWeight.w700)),
                ]),
              ),
              Expanded(child: Center(child: Text(title.toUpperCase(), style: AppTypography.display(11, color: AppColors.fg1)))),
              trailing ?? const SizedBox(width: 52),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedProgressBar extends StatefulWidget {
  final double value;
  final Color color;
  final double height;
  final double? width;

  const AnimatedProgressBar({super.key, required this.value, required this.color, this.height = 6, this.width});

  @override
  State<AnimatedProgressBar> createState() => _AnimatedProgressBarState();
}

class _AnimatedProgressBarState extends State<AnimatedProgressBar> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _anim = Tween<double>(begin: 0, end: widget.value.clamp(0, 1)).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (_, __) => Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: widget.color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(99),
        ),
        child: Stack(
          children: [
            FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: _anim.value,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [widget.color.withValues(alpha: 0.8), widget.color]),
                  borderRadius: BorderRadius.circular(99),
                  boxShadow: [BoxShadow(color: widget.color.withValues(alpha: 0.4), blurRadius: 6)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PulsingDot extends StatefulWidget {
  final Color color;
  final double size;
  const PulsingDot({super.key, required this.color, this.size = 8});
  @override
  State<PulsingDot> createState() => _PulsingDotState();
}

class _PulsingDotState extends State<PulsingDot> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);
  }
  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) => Opacity(
        opacity: 0.4 + _ctrl.value * 0.6,
        child: Container(width: widget.size, height: widget.size, decoration: BoxDecoration(color: widget.color, shape: BoxShape.circle)),
      ),
    );
  }
}
