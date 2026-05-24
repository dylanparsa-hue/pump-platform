import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class RecipeDetailsScreen extends StatelessWidget {
  const RecipeDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = context.read<UserStats>();
    final recipe = stats.activeRecipe;
    if (recipe == null) return const SizedBox();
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
                  onTap: () => stats.navigateTo('nutrition'),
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
                Expanded(child: Text(recipe.title, style: GoogleFonts.anton(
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
                  // Hero image
                  Container(
                    height: 220,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        NetImage(recipe.image, fit: BoxFit.cover),
                        Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                              colors: [Colors.transparent, Color(0xCC05070D)],
                              begin: Alignment.topCenter, end: Alignment.bottomCenter,
                              stops: [0.4, 1.0],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 14, left: 14,
                          child: Row(
                            children: [
                              _Chip(recipe.difficulty, AppColors.blue),
                              const SizedBox(width: 8),
                              _Chip(recipe.prepTime, AppColors.fg3),
                              const SizedBox(width: 8),
                              Row(children: [
                                const Icon(Icons.star_rounded, color: AppColors.warning, size: 13),
                                const SizedBox(width: 4),
                                Text('${recipe.rating}', style: GoogleFonts.spaceGrotesk(
                                  fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
                              ]),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Macro row
                  Row(
                    children: [
                      _MacroCard('${recipe.calories}', 'KCAL', AppColors.blue),
                      const SizedBox(width: 8),
                      _MacroCard('${recipe.protein}g', 'PROTEIN', AppColors.lime),
                      const SizedBox(width: 8),
                      _MacroCard('${recipe.carbs}g', 'CARBS', AppColors.warning),
                      const SizedBox(width: 8),
                      _MacroCard('${recipe.fats}g', 'FATS', AppColors.purple),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // Ingredients
                  Text('INGREDIENTS', style: GoogleFonts.inter(
                    fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.fg3, letterSpacing: 1.4)),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.bg2,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.hairline),
                    ),
                    child: Column(
                      children: recipe.ingredients.asMap().entries.map((entry) => Padding(
                        padding: EdgeInsets.only(bottom: entry.key < recipe.ingredients.length - 1 ? 12 : 0),
                        child: Row(
                          children: [
                            Container(
                              width: 6, height: 6,
                              decoration: BoxDecoration(color: AppColors.lime, shape: BoxShape.circle),
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Text(entry.value, style: GoogleFonts.inter(
                              fontSize: 13, color: AppColors.fg1))),
                          ],
                        ),
                      )).toList(),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Steps
                  Text('INSTRUCTIONS', style: GoogleFonts.inter(
                    fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.fg3, letterSpacing: 1.4)),
                  const SizedBox(height: 10),
                  ...recipe.steps.asMap().entries.map((entry) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 26, height: 26,
                          decoration: BoxDecoration(
                            color: AppColors.blue.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(7),
                            border: Border.all(color: AppColors.blue.withValues(alpha: 0.3)),
                          ),
                          child: Center(child: Text('${entry.key + 1}', style: GoogleFonts.spaceGrotesk(
                            fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.blueBright))),
                        ),
                        const SizedBox(width: 12),
                        Expanded(child: Text(entry.value, style: GoogleFonts.inter(
                          fontSize: 13, color: AppColors.fg2, height: 1.5))),
                      ],
                    ),
                  )),
                  const SizedBox(height: 24),

                  GestureDetector(
                    onTap: () {
                      stats.showToast('${recipe.title} logged!');
                      stats.navigateTo('nutrition');
                    },
                    child: Container(
                      width: double.infinity, height: 54,
                      decoration: BoxDecoration(
                        color: AppColors.lime,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [BoxShadow(
                          color: AppColors.lime.withValues(alpha: 0.35),
                          blurRadius: 20, offset: const Offset(0, 8))],
                      ),
                      child: Center(child: Text('LOG THIS MEAL', style: GoogleFonts.inter(
                        fontSize: 15, fontWeight: FontWeight.w700,
                        color: const Color(0xFF05070D), letterSpacing: 0.6))),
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

class _Chip extends StatelessWidget {
  final String label;
  final Color color;
  const _Chip(this.label, this.color);

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.18),
      borderRadius: BorderRadius.circular(999),
      border: Border.all(color: color.withValues(alpha: 0.4)),
    ),
    child: Text(label, style: GoogleFonts.inter(
      fontSize: 10, fontWeight: FontWeight.w700, color: color, letterSpacing: 0.4)),
  );
}

class _MacroCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _MacroCard(this.value, this.label, this.color);

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.bg2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Text(value, style: GoogleFonts.spaceGrotesk(
            fontSize: 15, fontWeight: FontWeight.w700, color: color)),
          const SizedBox(height: 2),
          Text(label, style: GoogleFonts.inter(
            fontSize: 8, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 1)),
        ],
      ),
    ),
  );
}
