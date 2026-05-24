import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class StoreDashboard extends StatefulWidget {
  const StoreDashboard({super.key});
  @override
  State<StoreDashboard> createState() => _StoreDashboardState();
}

class _StoreDashboardState extends State<StoreDashboard> {
  String _cat = 'all';

  static const _categories = [
    ('all', 'All', Icons.apps),
    ('supplements', 'Supplements', Icons.science_outlined),
    ('merch', 'Merch', Icons.shopping_bag_outlined),
    ('equipment', 'Equipment', Icons.fitness_center),
    ('snacks', 'Snacks', Icons.fastfood_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final stats = context.watch<UserStats>();

    final filtered = _cat == 'all'
        ? initialProducts
        : initialProducts.where((p) => p.category.toLowerCase() == _cat).toList();

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 60),

                // ── Header
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Fuel & gear', style: GoogleFonts.inter(fontSize: 12, color: AppColors.fg3)),
                            Text('STORE', style: GoogleFonts.anton(fontSize: 30, color: AppColors.fg1, letterSpacing: 1)),
                          ],
                        ),
                      ),
                      Container(
                        width: 40, height: 40, margin: const EdgeInsets.only(right: 8),
                        decoration: BoxDecoration(color: AppColors.bg2, shape: BoxShape.circle, border: Border.all(color: AppColors.hairline)),
                        child: const Icon(Icons.search, color: AppColors.fg2, size: 18),
                      ),
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: AppColors.bg2, shape: BoxShape.circle, border: Border.all(color: AppColors.hairline)),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            const Icon(Icons.shopping_cart_outlined, color: AppColors.fg2, size: 18),
                            Positioned(top: 4, right: 4,
                              child: Container(
                                width: 16, height: 16,
                                decoration: const BoxDecoration(color: AppColors.lime, shape: BoxShape.circle),
                                child: Center(child: Text('2', style: GoogleFonts.inter(fontSize: 9, fontWeight: FontWeight.w700, color: Color(0xFF05070D)))),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Wallet banner
                GestureDetector(
                  onTap: () => stats.navigateTo('coins-wallet'),
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF0A1428), Color(0xFF1B3160), AppColors.blue],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      border: Border.all(color: Colors.white10),
                      boxShadow: [BoxShadow(color: AppColors.blue.withValues(alpha: 0.25), blurRadius: 32, offset: const Offset(0, 12))],
                    ),
                    child: Stack(
                      children: [
                        Positioned(top: -20, right: -20,
                          child: Container(
                            width: 140, height: 140,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: RadialGradient(colors: [AppColors.lime.withValues(alpha: 0.35), Colors.transparent]),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text('YOUR WALLET', style: GoogleFonts.inter(fontSize: 10, color: Colors.white70, letterSpacing: 1.6, fontWeight: FontWeight.w600)),
                              const SizedBox(height: 6),
                              Row(crossAxisAlignment: CrossAxisAlignment.baseline, textBaseline: TextBaseline.alphabetic, children: [
                                Text('${stats.coins}', style: GoogleFonts.spaceGrotesk(fontSize: 36, fontWeight: FontWeight.w700, color: AppColors.lime, height: 1)),
                                const SizedBox(width: 8),
                                Text('COINS', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.6)),
                              ]),
                              const SizedBox(height: 6),
                              Text('Worth \$${(stats.coins * 0.007).toStringAsFixed(0)} in store discounts',
                                style: GoogleFonts.inter(fontSize: 11, color: Colors.white70)),
                            ]),
                            Container(
                              width: 64, height: 64,
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(color: Colors.white24),
                              ),
                              child: const Icon(Icons.monetization_on_outlined, color: AppColors.lime, size: 32),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Categories
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                    scrollDirection: Axis.horizontal,
                    itemCount: _categories.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 8),
                    itemBuilder: (_, i) {
                      final (id, label, icon) = _categories[i];
                      final active = _cat == id;
                      return GestureDetector(
                        onTap: () => setState(() => _cat = id),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: active ? AppColors.blue : AppColors.bg2,
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(color: active ? AppColors.blue : AppColors.hairline),
                            boxShadow: active ? [BoxShadow(color: AppColors.blue.withValues(alpha: 0.4), blurRadius: 16, offset: const Offset(0, 4))] : null,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(icon, size: 13, color: active ? Colors.white : AppColors.fg2),
                              const SizedBox(width: 6),
                              Text(label.toUpperCase(), style: GoogleFonts.inter(
                                fontSize: 11, fontWeight: FontWeight.w700,
                                color: active ? Colors.white : AppColors.fg2, letterSpacing: 0.6,
                              )),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 18),

                // ── Featured item
                GestureDetector(
                  onTap: () => stats.navigateTo('product-detail'),
                  child: Container(
                    margin: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 110, height: 110,
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
                          clipBehavior: Clip.antiAlias,
                          child: NetImage(initialProducts[0].image, fit: BoxFit.cover),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(color: AppColors.lime, borderRadius: BorderRadius.circular(6)),
                                child: Text('HOT · -20%', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.w700, color: const Color(0xFF05070D))),
                              ),
                              const SizedBox(height: 6),
                              Text('WHEY ISOLATE 2KG', style: GoogleFonts.anton(fontSize: 18, color: AppColors.fg1, letterSpacing: 0.5)),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Text('\$54.99', style: GoogleFonts.spaceGrotesk(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.lime)),
                                  const SizedBox(width: 8),
                                  Text('\$69.99', style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg3, decoration: TextDecoration.lineThrough)),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  const Icon(Icons.monetization_on_outlined, size: 11, color: AppColors.blueBright),
                                  const SizedBox(width: 4),
                                  Text('Earn +270 Pump Coins', style: GoogleFonts.inter(fontSize: 11, color: AppColors.blueBright)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // ── Products grid
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: Text('ALL PRODUCTS', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.fg3, letterSpacing: 1.4)),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 120),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12,
                      childAspectRatio: 0.72,
                    ),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final p = filtered[i];
                      return GestureDetector(
                        onTap: () => stats.navigateTo('product-detail'),
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.bg2,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: AppColors.hairline),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    NetImage(p.image, fit: BoxFit.cover),
                                    Positioned(
                                      bottom: 8, right: 8,
                                      child: Container(
                                        width: 32, height: 32,
                                        decoration: const BoxDecoration(color: AppColors.lime, shape: BoxShape.circle),
                                        child: const Icon(Icons.add, size: 16, color: Color(0xFF05070D)),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(p.name, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.fg1),
                                      maxLines: 2, overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        Text('\$${p.priceUSD.toStringAsFixed(2)}',
                                          style: GoogleFonts.spaceGrotesk(fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Row(children: [
                                      const Icon(Icons.monetization_on_outlined, size: 11, color: AppColors.lime),
                                      const SizedBox(width: 3),
                                      Text('+${p.priceCoins} coins',
                                        style: GoogleFonts.inter(fontSize: 10, color: AppColors.lime)),
                                    ]),
                                  ],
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
        ],
      ),
    );
  }
}
