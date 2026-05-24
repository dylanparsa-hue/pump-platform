import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';

class PhoneFrame extends StatefulWidget {
  final Widget child;
  const PhoneFrame({super.key, required this.child});
  @override
  State<PhoneFrame> createState() => _PhoneFrameState();
}

class _PhoneFrameState extends State<PhoneFrame> {
  String _time = '';
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(minutes: 1), (_) => _updateTime());
  }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  void _updateTime() {
    final now = DateTime.now();
    final h = now.hour;
    final m = now.minute.toString().padLeft(2, '0');
    setState(() => _time = '$h:$m');
  }

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();

    return Center(
      child: Container(
        width: 385,
        height: 780,
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(52),
          border: Border.all(color: const Color(0xFF1F2023), width: 10),
          boxShadow: [
            BoxShadow(color: Colors.black.withValues(alpha: 0.85), blurRadius: 60, offset: const Offset(0, 25)),
            BoxShadow(color: config.primaryColor.withValues(alpha: 0.06), blurRadius: 80, spreadRadius: 10),
            BoxShadow(color: Colors.white.withValues(alpha: 0.03), blurRadius: 0, spreadRadius: 1),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            Column(
              children: [
                // Status bar
                _StatusBar(time: _time),
                // Content
                Expanded(child: widget.child),
                // Bottom home indicator
                Container(
                  height: 18, color: Colors.black,
                  child: Center(
                    child: Container(
                      width: 128, height: 4,
                      decoration: BoxDecoration(color: const Color(0xFF333333), borderRadius: BorderRadius.circular(99)),
                    ),
                  ),
                ),
              ],
            ),
            // Side buttons — purely decorative
            Positioned(left: -10, top: 112, child: _SideButton(height: 28)),
            Positioned(left: -10, top: 160, child: _SideButton(height: 48)),
            Positioned(left: -10, top: 220, child: _SideButton(height: 48)),
            Positioned(right: -10, top: 176, child: _SideButton(height: 64)),
            // Glass sheen overlay
            Positioned.fill(
              child: IgnorePointer(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.white.withValues(alpha: 0.02), Colors.transparent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      stops: const [0, 0.5],
                    ),
                    borderRadius: BorderRadius.circular(42),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  final String time;
  const _StatusBar({required this.time});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: Colors.black,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Stack(
        children: [
          // Time left
          Align(
            alignment: Alignment.centerLeft,
            child: Text(time, style: const TextStyle(color: Color(0xFFF5F5F5), fontFamily: 'JetBrainsMono', fontSize: 13, fontWeight: FontWeight.w600)),
          ),
          // Dynamic Island center
          Center(
            child: Container(
              width: 100, height: 24,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: const Color(0xFF1A1A1A), width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    width: 12, height: 12,
                    margin: const EdgeInsets.only(right: 6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF060A16),
                      border: Border.all(color: const Color(0xFF1B3152), width: 1),
                    ),
                    child: Center(
                      child: Container(width: 4, height: 4, decoration: const BoxDecoration(color: Color(0x661B3152), shape: BoxShape.circle)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Right indicators
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('5G', style: TextStyle(color: Color(0xFF00FFFF), fontFamily: 'JetBrainsMono', fontSize: 9, fontWeight: FontWeight.w700)),
                const SizedBox(width: 4),
                const Icon(Icons.wifi, color: Color(0xFFD4D4D8), size: 13),
                const SizedBox(width: 4),
                const Icon(Icons.battery_full, color: Color(0xFFE4E4E7), size: 16),
                const Text('98%', style: TextStyle(color: Color(0xFFCCCCCC), fontFamily: 'JetBrainsMono', fontSize: 9)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SideButton extends StatelessWidget {
  final double height;
  const _SideButton({required this.height});
  @override
  Widget build(BuildContext context) {
    return Container(width: 3, height: height, decoration: BoxDecoration(color: const Color(0xFF2A2A2A), borderRadius: BorderRadius.circular(2)));
  }
}
