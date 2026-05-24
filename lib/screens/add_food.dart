import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../config/app_config.dart';
import '../data/models.dart';
import '../data/mock_data.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AddFoodScreen extends StatefulWidget {
  const AddFoodScreen({super.key});
  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final _search = TextEditingController();
  String _query = '';
  FoodItem? _selected;

  @override
  void dispose() { _search.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final stats = context.read<UserStats>();
    final top = MediaQuery.of(context).padding.top;

    final filtered = initialFoodItems.where((f) =>
      f.name.toLowerCase().contains(_query.toLowerCase())
    ).toList();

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
                Text('ADD FOOD', style: GoogleFonts.anton(fontSize: 18, color: AppColors.fg1, letterSpacing: 0.5)),
              ],
            ),
          ),

          // ── Search bar
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.bg2,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.hairline),
              ),
              child: Row(
                children: [
                  const Padding(padding: EdgeInsets.only(left: 14),
                    child: Icon(Icons.search, color: AppColors.fg3, size: 18)),
                  Expanded(
                    child: TextField(
                      controller: _search,
                      style: GoogleFonts.inter(fontSize: 13, color: AppColors.fg1),
                      decoration: InputDecoration(
                        hintText: 'Search foods...',
                        hintStyle: GoogleFonts.inter(fontSize: 13, color: AppColors.fg4),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.all(14),
                      ),
                      onChanged: (v) => setState(() => _query = v),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      stats.scannerType = 'barcode';
                      stats.navigateTo('scanner');
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 14),
                      child: const Icon(Icons.qr_code_scanner, color: AppColors.blueBright, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Selected item detail
          if (_selected != null) _buildSelected(context, stats),

          // ── Food list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final f = filtered[i];
                final isSel = _selected?.id == f.id;
                return GestureDetector(
                  onTap: () => setState(() => _selected = isSel ? null : f),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isSel ? AppColors.blue.withValues(alpha: 0.08) : AppColors.bg2,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: isSel ? AppColors.blue : AppColors.hairline,
                        width: isSel ? 1.5 : 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40, height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.blue.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: const Icon(Icons.restaurant_outlined, color: AppColors.blueBright, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(f.name, style: GoogleFonts.inter(
                                fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                              const SizedBox(height: 2),
                              Text('${f.protein}g P · ${f.carbs}g C · ${f.fats}g F',
                                style: GoogleFonts.spaceGrotesk(fontSize: 10, color: AppColors.fg4)),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('${f.calories}', style: GoogleFonts.spaceGrotesk(
                              fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.fg1)),
                            Text('kcal', style: GoogleFonts.inter(fontSize: 9, color: AppColors.fg4)),
                          ],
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
    );
  }

  Widget _buildSelected(BuildContext context, UserStats stats) {
    final f = _selected!;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 4, 20, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.blue.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.blue.withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: Text(f.name, style: GoogleFonts.inter(
                fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.fg1))),
              Text('${f.calories} kcal', style: GoogleFonts.spaceGrotesk(
                fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.blueBright)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _Macro('${f.protein}g', 'Protein', AppColors.blue),
              _Macro('${f.carbs}g', 'Carbs', AppColors.lime),
              _Macro('${f.fats}g', 'Fats', AppColors.purple),
            ],
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: () {
              stats.addFoodItem(f);
              stats.showToast('${f.name} logged!');
              stats.navigateTo('nutrition');
            },
            child: Container(
              width: double.infinity, height: 44,
              decoration: BoxDecoration(
                color: AppColors.lime,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [BoxShadow(
                  color: AppColors.lime.withValues(alpha: 0.35),
                  blurRadius: 14, offset: const Offset(0, 5))],
              ),
              child: Center(child: Text('LOG THIS FOOD', style: GoogleFonts.inter(
                fontSize: 13, fontWeight: FontWeight.w700,
                color: const Color(0xFF05070D), letterSpacing: 0.4))),
            ),
          ),
        ],
      ),
    );
  }
}

class _Macro extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  const _Macro(this.value, this.label, this.color);

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(value, style: GoogleFonts.spaceGrotesk(
        fontSize: 15, fontWeight: FontWeight.w700, color: color)),
      const SizedBox(height: 2),
      Text(label, style: GoogleFonts.inter(
        fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.fg4, letterSpacing: 0.6)),
    ],
  );
}
