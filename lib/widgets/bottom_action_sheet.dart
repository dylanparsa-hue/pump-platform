import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';

class BottomActionSheet extends StatefulWidget {
  const BottomActionSheet({super.key});
  @override
  State<BottomActionSheet> createState() => _BottomActionSheetState();
}

class _BottomActionSheetState extends State<BottomActionSheet> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<Offset> _slide;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 380));
    _slide = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _ctrl.forward();
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  Future<void> _close(UserStats stats) async {
    await _ctrl.reverse();
    stats.showBottomSheet = false;
    stats.notifyListeners();
  }

  @override
  Widget build(BuildContext context) {
    final config = context.read<AppConfig>();
    final stats = context.read<UserStats>();

    final options = [
      _Option(Icons.camera_alt, const Color(0xFF3B82F6), 'Scan Food Photo', 'Instantly detect macros from your camera plate', 'scan-food'),
      _Option(Icons.qr_code_scanner, const Color(0xFF84CC16), 'Scan Food Barcode', 'Read grocery barcodes to register item calories', 'scan-barcode'),
      _Option(Icons.receipt_long, const Color(0xFFA855F7), 'Scan Café Menu', 'Aura scan gym juice bars to index custom shakes', 'scan-menu'),
      _Option(Icons.add, const Color(0xFFFB923C), 'Add Meal Manually', 'Input metrics directly: Prot, Carb, Fat breakdowns', 'manual-meal'),
      _Option(Icons.trending_up, const Color(0xFF14B8A6), 'Log Weight & Progress', 'Record daily weight, bodyfat, and alignment photos', 'log-progress'),
    ];

    return FadeTransition(
      opacity: _fade,
      child: GestureDetector(
        onTap: () => _close(stats),
        child: Container(
          color: Colors.black.withValues(alpha: 0.45),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              SlideTransition(
                position: _slide,
                child: GestureDetector(
                  onTap: () {}, // prevent close on sheet tap
                  child: ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
                        decoration: BoxDecoration(
                          color: AppColors.bg2,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                          border: Border(top: BorderSide(color: AppColors.hairline)),
                          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 40, offset: const Offset(0, -10))],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Drag handle
                            Center(
                              child: Container(
                                width: 48, height: 4,
                                decoration: BoxDecoration(color: AppColors.hairline2, borderRadius: BorderRadius.circular(99)),
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('QUICK ADD', style: AppTypography.display(22, color: AppColors.fg1)),
                                    ],
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => _close(stats),
                                  child: Container(
                                    width: 32, height: 32,
                                    decoration: BoxDecoration(
                                      color: AppColors.bg3,
                                      shape: BoxShape.circle,
                                      border: Border.all(color: AppColors.hairline),
                                    ),
                                    child: const Icon(Icons.close, color: AppColors.fg3, size: 16),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            ...options.asMap().entries.map((e) {
                              final opt = e.value;
                              return _buildOption(context, opt, config, stats);
                            }),
                            const SizedBox(height: 8),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOption(BuildContext context, _Option opt, AppConfig config, UserStats stats) {
    return GestureDetector(
      onTap: () async {
        await _ctrl.reverse();
        stats.showBottomSheet = false;
        stats.notifyListeners();
        if (opt.key == 'scan-food' || opt.key == 'scan-barcode' || opt.key == 'scan-menu') {
          stats.scannerType = opt.key.replaceFirst('scan-', '');
          stats.navigateTo('scanner');
        } else if (opt.key == 'manual-meal') {
          stats.navigateTo('add-food');
        } else if (opt.key == 'log-progress') {
          stats.navigateTo('log-progress');
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.bg3,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.hairline),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: opt.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: opt.color.withValues(alpha: 0.25)),
              ),
              child: Icon(opt.icon, color: opt.color, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(opt.label, style: AppTypography.display(12, color: AppColors.fg1)),
                  Text(opt.desc, style: AppTypography.body(10, color: AppColors.fg3), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppColors.fg4, size: 16),
          ],
        ),
      ),
    );
  }
}

class _Option {
  final IconData icon;
  final Color color;
  final String label;
  final String desc;
  final String key;
  const _Option(this.icon, this.color, this.label, this.desc, this.key);
}
