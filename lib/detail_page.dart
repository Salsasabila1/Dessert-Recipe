import 'package:flutter/material.dart';

import 'data_recipe.dart';
import 'favorite_data.dart';
import 'mobile_frame.dart';
import 'welcome_page.dart';

// BAGIAN HALAMAN DETAIL
// Halaman ini menampilkan informasi lengkap dari satu resep.
class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.recipe});

  final Recipe recipe;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  @override
  Widget build(BuildContext context) {
    // BAGIAN DATA DETAIL
    // Mengambil resep yang dikirim dari halaman sebelumnya.
    final recipe = widget.recipe;
    final isFavorite = isFavoriteRecipe(recipe);

    return Scaffold(
      backgroundColor: Colors.black,
      body: MobileFrame(
        child: Container(
          color: sweetCream,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _DetailHeader(onBack: () => Navigator.of(context).pop()),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(22, 24, 22, 36),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(
                        recipe.image,
                        width: double.infinity,
                        height: 260,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            recipe.name,
                            style: const TextStyle(
                              color: sweetRed,
                              fontSize: 24,
                              height: 1.1,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              toggleFavoriteRecipe(recipe);
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            fixedSize: const Size(58, 38),
                            side: const BorderSide(color: sweetRed),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: const Color(0xFFA1242F),
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    Text(
                      recipe.description,
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.45,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: _FactBox(
                            icon: Icons.history_rounded,
                            title: 'Cooking time',
                            value: recipe.cookingTime,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _FactBox(
                            icon: Icons.restaurant_rounded,
                            title: 'Serving',
                            value: recipe.serving,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _FactBox(
                            icon: Icons.ads_click_rounded,
                            title: 'Difficulty',
                            value: recipe.difficulty,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    _RecipeSection(
                      title: 'ingridients (${recipe.ingredients.length})',
                      initiallyExpanded: true,
                      child: _IngredientTable(ingredients: recipe.ingredients),
                    ),
                    _RecipeSection(
                      title: 'How to cook',
                      initiallyExpanded: true,
                      child: _StepList(steps: recipe.steps),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// BAGIAN HEADER DETAIL
// Header merah berisi tombol kembali dan logo.
class _DetailHeader extends StatelessWidget {
  const _DetailHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      color: sweetRed,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            children: [
              SizedBox(
                width: 46,
                child: IconButton(
                  onPressed: onBack,
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Image.asset(
                    'assets/images/logo-w.png',
                    width: 190,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 46),
            ],
          ),
        ),
      ),
    );
  }
}

// BAGIAN KOTAK INFORMASI
// Dipakai untuk cooking time, serving, dan difficulty.
class _FactBox extends StatelessWidget {
  const _FactBox({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black12),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 24, color: Colors.black),
          const SizedBox(width: 6),
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11, height: 1.15),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// BAGIAN SECTION RESEP
// Section yang bisa dibuka/tutup untuk ingredients dan how to cook.
class _RecipeSection extends StatelessWidget {
  const _RecipeSection({
    required this.title,
    required this.child,
    this.initiallyExpanded = false,
  });

  final String title;
  final Widget child;
  final bool initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: 18),
        iconColor: const Color(0xFFA1242F),
        collapsedIconColor: const Color(0xFFA1242F),
        title: Text(
          title,
          style: const TextStyle(
            color: sweetRed,
            fontSize: 21,
            fontWeight: FontWeight.w900,
          ),
        ),
        children: [
          const Divider(color: Color(0xFFA1242F), height: 1),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

// BAGIAN TABEL BAHAN
// Menampilkan daftar bahan dan takarannya.
class _IngredientTable extends StatelessWidget {
  const _IngredientTable({required this.ingredients});

  final List<RecipeIngredient> ingredients;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.black),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            for (int i = 0; i < ingredients.length; i++)
              Container(
                decoration: BoxDecoration(
                  border: i == ingredients.length - 1
                      ? null
                      : const Border(bottom: BorderSide(color: Colors.black38)),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 5,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        child: Text(
                          ingredients[i].name,
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 8,
                        ),
                        child: Text(
                          ingredients[i].amount,
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// BAGIAN DAFTAR LANGKAH
// Menampilkan urutan cara membuat resep.
class _StepList extends StatelessWidget {
  const _StepList({required this.steps});

  final List<RecipeStep> steps;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (int i = 0; i < steps.length; i++) ...[
          Text(
            '${i + 1}. ${steps[i].title}',
            style: const TextStyle(fontSize: 16, height: 1.35),
          ),
          const SizedBox(height: 3),
          ...steps[i].notes.map(
            (note) => Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 3),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '• ',
                    style: TextStyle(fontSize: 16, height: 1.35),
                  ),
                  Expanded(
                    child: Text(
                      note,
                      style: const TextStyle(fontSize: 15, height: 1.35),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
        ],
      ],
    );
  }
}
