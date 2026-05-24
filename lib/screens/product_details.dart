import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = context.watch<AppConfig>();
    final stats = context.watch<UserStats>();
    final product = stats.selectedProduct;
    if (product == null) return const SizedBox();

    final canAfford = stats.coins >= product.priceCoins;
    final top = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: Column(
        children: [
          // ── Header
          Container(
            padding: EdgeInsets.only(top: top + 8, left: 20, right: 20, bottom: 14),
            decoration: const BoxDecoration(
              color: AppColors.bg0,
              border: Border(bottom: BorderSide(color: AppColors.hairline)),
            ),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => stats.navigateTo('store'),
                  child: Container(
                    width: 38, height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: const Icon(Icons.arrow_back, color: AppColors.fg2, size: 18),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(child: Text(product.name, style: GoogleFonts.anton(
                  fontSize: 18, color: AppColors.fg1, letterSpacing: 0.5),
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
              ],
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product hero image
                  Container(
                    height: 260,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        NetImage(product.image, fit: BoxFit.cover),
                        // Bottom gradient
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, Color(0xCC05070D)],
                              begin: Alignment.topCenter, end: Alignment.bottomCenter,
                              stops: [0.4, 1.0],
                            ),
                          ),
                        ),
                        if (product.discountBadge != null)
                          Positioned(
                            top: 14, right: 14,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: AppColors.danger,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(product.discountBadge!, style: GoogleFonts.inter(
                                fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                            ),
                          ),
                        Positioned(
                          bottom: 14, left: 14,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: AppColors.blue.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(color: AppColors.blue.withValues(alpha: 0.4)),
                            ),
                            child: Text(product.category.toUpperCase(), style: GoogleFonts.inter(
                              fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.blueBright, letterSpacing: 0.8)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Name + price row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(product.name, style: GoogleFonts.anton(
                          fontSize: 24, color: AppColors.fg1, letterSpacing: 0.3, height: 1.1)),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (product.oldPriceUSD != null)
                            Text('\$${product.oldPriceUSD!.toStringAsFixed(0)}',
                              style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg4,
                                decoration: TextDecoration.lineThrough)),
                          Text('\$${product.priceUSD.toStringAsFixed(0)}', style: GoogleFonts.spaceGrotesk(
                            fontSize: 28, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ...List.generate(5, (i) => Icon(
                                i < product.rating.floor() ? Icons.star_rounded : Icons.star_border_rounded,
                                color: AppColors.warning, size: 13,
                              )),
                              const SizedBox(width: 4),
                              Text('${product.rating}', style: GoogleFonts.spaceGrotesk(
                                fontSize: 11, color: AppColors.fg3)),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  Text(product.description, style: GoogleFonts.inter(
                    fontSize: 13, color: AppColors.fg2, height: 1.6)),
                  const SizedBox(height: 20),

                  // Coin purchase option
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withValues(alpha: 0.07),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.warning.withValues(alpha: 0.25)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44, height: 44,
                          decoration: BoxDecoration(color: AppColors.warning, borderRadius: BorderRadius.circular(13)),
                          child: const Icon(Icons.monetization_on, color: Color(0xFF05070D), size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Pay with ${config.coinName}', style: GoogleFonts.inter(
                                fontSize: 14, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                              Text('You have ${stats.coins} coins',
                                style: GoogleFonts.inter(fontSize: 11,
                                  color: canAfford ? AppColors.success : AppColors.danger)),
                            ],
                          ),
                        ),
                        Text('${product.priceCoins}', style: GoogleFonts.spaceGrotesk(
                          fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.warning)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Buy button
                  GestureDetector(
                    onTap: () => stats.showToast('${product.name} added to cart!'),
                    child: Container(
                      width: double.infinity, height: 54,
                      decoration: BoxDecoration(
                        color: AppColors.lime,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.35),
                          blurRadius: 20, offset: const Offset(0, 8))],
                      ),
                      child: Center(child: Text(
                        'Buy Now — \$${product.priceUSD.toStringAsFixed(0)}',
                        style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w700,
                          color: const Color(0xFF05070D), letterSpacing: 0.4))),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Coins button
                  GestureDetector(
                    onTap: canAfford ? () {
                      stats.spendCoins(product.priceCoins);
                      stats.showToast('Purchased with ${product.priceCoins} ${config.coinName}!');
                      stats.navigateTo('store');
                    } : null,
                    child: Container(
                      width: double.infinity, height: 52,
                      decoration: BoxDecoration(
                        color: canAfford ? AppColors.warning.withValues(alpha: 0.1) : AppColors.bg3,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: canAfford ? AppColors.warning.withValues(alpha: 0.4) : AppColors.hairline),
                      ),
                      child: Center(child: Text(
                        canAfford
                          ? 'Use ${product.priceCoins} ${config.coinName}'
                          : 'Not Enough Coins',
                        style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w700,
                          color: canAfford ? AppColors.warning : AppColors.fg4))),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
