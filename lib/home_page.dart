import 'package:flutter/material.dart';
import 'package:flutter_application_1/data_recipe.dart';
import 'package:flutter_application_1/detail_page.dart';
import 'package:flutter_application_1/favorite_data.dart';
import 'package:flutter_application_1/favorite_page.dart';
import 'package:flutter_application_1/mobile_frame.dart';
import 'package:flutter_application_1/welcome_page.dart';

// BAGIAN HALAMAN HOME
// Halaman utama untuk melihat resep, memilih kategori, dan menambah favorit.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // BAGIAN STATE KATEGORI
  // Menyimpan kategori yang sedang dipilih oleh user.
  String selectedCategory = 'ALL';

  @override
  Widget build(BuildContext context) {
    // BAGIAN LOGIKA FILTER
    // Boolean ini menentukan resep mana yang muncul pada kategori tertentu.
    final judulBagian = selectedCategory == 'ALL' ? 'Recomended' : 'Recipe';

    final showPanna = selectedCategory == 'ALL' || selectedCategory == 'MILK';
    final showCheesecake =
        selectedCategory == 'ALL' || selectedCategory == 'CHEESE';
    final showBrownies =
        selectedCategory == 'ALL' || selectedCategory == 'CHOCOLATE';
    final showSando = selectedCategory == 'ALL' || selectedCategory == 'MILK';
    final showBanana = selectedCategory == 'ALL' || selectedCategory == 'MILK';
    final showCheeseballs =
        selectedCategory == 'ALL' || selectedCategory == 'CHEESE';
    final showChocolateFudge =
        selectedCategory == 'ALL' || selectedCategory == 'CHOCOLATE';
    final showHamCheese =
        selectedCategory == 'ALL' || selectedCategory == 'CHEESE';
    final showCrepe =
        selectedCategory == 'ALL' || selectedCategory == 'CHOCOLATE';
    final showSandwich =
        selectedCategory == 'ALL' || selectedCategory == 'CHEESE';
    final showTart =
        selectedCategory == 'ALL' || selectedCategory == 'CHOCOLATE';

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: MobileFrame(
          child: Container(
            color: sweetCream,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _header(),
                  const SizedBox(height: 22),
                  _banner(),
                  const SizedBox(height: 20),
                  _categoryList(),
                  const SizedBox(height: 24),
                  _sectionTitle(judulBagian),
                  const SizedBox(height: 14),
                  if (selectedCategory == 'ALL') ...[
                    if (showPanna) _recommendedCard(recipe: recipes[0]),
                    if (showCheesecake) _recommendedCard(recipe: recipes[1]),
                    const SizedBox(height: 8),
                    _sectionTitle('Other Recipe'),
                    const SizedBox(height: 14),
                    _otherRecipeList(
                      showBrownies: showBrownies,
                      showSando: showSando,
                      showBanana: showBanana,
                      showCheeseballs: showCheeseballs,
                      showChocolatefudge: showChocolateFudge,
                      showHamCheese: showHamCheese,
                      showCrepe: showCrepe,
                      showSandwich: showSandwich,
                      showTart: showTart,
                    ),
                  ],
                  if (selectedCategory == 'CHOCOLATE') ...[
                    _recommendedCard(recipe: recipes[2]),
                    _recommendedCard(recipe: recipes[6]),
                    _recommendedCard(recipe: recipes[8]),
                    _recommendedCard(recipe: recipes[10]),
                  ],
                  if (selectedCategory == 'MILK') ...[
                    if (showPanna) _recommendedCard(recipe: recipes[0]),
                    if (showSando) _recommendedCard(recipe: recipes[3]),
                    if (showBanana) _recommendedCard(recipe: recipes[4]),
                  ],
                  if (selectedCategory == 'CHEESE') ...[
                    if (showCheesecake) _recommendedCard(recipe: recipes[1]),
                    if (showCheeseballs) _recommendedCard(recipe: recipes[5]),
                    if (showHamCheese) _recommendedCard(recipe: recipes[7]),
                    if (showSandwich) _recommendedCard(recipe: recipes[9]),
                    const SizedBox(height: 34),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // BAGIAN HEADER
  // Berisi tombol kembali, logo, dan tombol menuju halaman favorit.
  Widget _header() {
    return Container(
      width: double.infinity,
      height: 120,
      color: sweetRed,
      child: Row(
        children: [
          const SizedBox(width: 12),
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const WelcomePage()),
              );
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 28,
            ),
          ),
          const Spacer(),
          Image.asset(
            'assets/images/logo-w.png',
            width: 150,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          GestureDetector(
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const FavoritePage()),
              );

              setState(() {});
            },
            child: Container(
              width: 46,
              height: 36,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.favorite, color: Colors.white, size: 22),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
    );
  }

  // BAGIAN BANNER
  // Menampilkan gambar utama di bawah header.
  Widget _banner() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Image.asset(
          'assets/images/header.png',
          width: double.infinity,
          height: 150,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  // BAGIAN DAFTAR KATEGORI
  // Menampilkan tombol kategori secara horizontal.
  Widget _categoryList() {
    return SizedBox(
      width: double.infinity,
      height: 36,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _categoryButton('ALL'),
            _categoryButton('CHOCOLATE'),
            _categoryButton('MILK'),
            _categoryButton('CHEESE'),
          ],
        ),
      ),
    );
  }

  // BAGIAN TOMBOL KATEGORI
  // Tombol ini mengubah selectedCategory saat ditekan.
  Widget _categoryButton(String text) {
    final isSelected = selectedCategory == text;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = text;
        });
      },
      child: Container(
        width: 90,
        height: 36,
        margin: const EdgeInsets.only(right: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? sweetRed : Colors.transparent,
          border: Border.all(color: sweetRed),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontSize: 9,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }

  // BAGIAN JUDUL SECTION
  // Digunakan untuk judul seperti Recomended, Recipe, dan Other Recipe.
  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: Text(
          title,
          style: const TextStyle(
            color: sweetRed,
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  // BAGIAN CARD RECOMMENDED
  // Card besar untuk resep utama atau hasil filter kategori.
  Widget _recommendedCard({required Recipe recipe}) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(recipe: recipe)),
        );

        setState(() {});
      },
      child: Container(
        width: double.infinity,
        height: 172,
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 14),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: sweetCard,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.asset(
                recipe.image,
                width: 102,
                height: 116,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.category,
                    style: const TextStyle(
                      color: Color(0xFFA1242F),
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    recipe.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    recipe.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFA1242F),
                      fontSize: 11,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Divider(color: Color(0xFFA1242F), height: 1),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _tag('${recipe.ingredients.length} ingredients'),
                      ),
                      const SizedBox(width: 8),
                      Expanded(child: _tag(recipe.difficulty)),
                      const SizedBox(width: 8),
                      _favoriteButton(recipe, 30, 26, 15),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // BAGIAN LIST OTHER RECIPE
  // Mengatur card kecil agar tetap 3 item per baris.
  Widget _otherRecipeList({
    required bool showBrownies,
    required bool showSando,
    required bool showBanana,
    required bool showCheeseballs,
    required bool showChocolatefudge,
    required bool showHamCheese,
    required bool showCrepe,
    required bool showSandwich,
    required bool showTart,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: LayoutBuilder(
        builder: (context, ukuranList) {
          const jarakAntarCard = 12.0;
          final lebarCard = (ukuranList.maxWidth - (jarakAntarCard * 2)) / 3;

          return Wrap(
            spacing: jarakAntarCard,
            runSpacing: jarakAntarCard,
            children: [
              if (showBrownies)
                _smallCard(recipe: recipes[2], lebarCard: lebarCard),
              if (showSando)
                _smallCard(recipe: recipes[3], lebarCard: lebarCard),
              if (showBanana)
                _smallCard(recipe: recipes[4], lebarCard: lebarCard),
              if (showCheeseballs)
                _smallCard(recipe: recipes[5], lebarCard: lebarCard),
              if (showChocolatefudge)
                _smallCard(recipe: recipes[6], lebarCard: lebarCard),
              if (showHamCheese)
                _smallCard(recipe: recipes[7], lebarCard: lebarCard),
              if (showCrepe)
                _smallCard(recipe: recipes[8], lebarCard: lebarCard),
              if (showSandwich)
                _smallCard(recipe: recipes[9], lebarCard: lebarCard),
              if (showTart)
                _smallCard(recipe: recipes[10], lebarCard: lebarCard),
            ],
          );
        },
      ),
    );
  }

  // BAGIAN CARD KECIL
  // Card untuk daftar Other Recipe.
  Widget _smallCard({required Recipe recipe, required double lebarCard}) {
    final tinggiGambar = lebarCard * 1.08;
    final tinggiCard = lebarCard * 1.9;

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(recipe: recipe)),
        );

        setState(() {});
      },
      child: Container(
        width: lebarCard,
        height: tinggiCard,
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: sweetCard,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: Image.asset(
                recipe.image,
                width: double.infinity,
                height: tinggiGambar,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    recipe.category,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFFA1242F),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                _favoriteButton(recipe, 24, 20, 12),
              ],
            ),
            const SizedBox(height: 5),
            Text(
              recipe.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900),
            ),
          ],
        ),
      ),
    );
  }

  // BAGIAN TOMBOL FAVORIT
  // Tombol love untuk menambah atau menghapus resep dari favorit.
  Widget _favoriteButton(
    Recipe recipe,
    double width,
    double height,
    double iconSize,
  ) {
    final sudahFavorit = isFavoriteRecipe(recipe);

    return GestureDetector(
      onTap: () {
        setState(() {
          toggleFavoriteRecipe(recipe);
        });
      },
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: const Color(0xFFA1242F),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Icon(
          sudahFavorit ? Icons.favorite : Icons.favorite_border,
          color: Colors.white,
          size: iconSize,
        ),
      ),
    );
  }

  // BAGIAN TAG INFO
  // Label kecil untuk jumlah bahan dan tingkat kesulitan.
  Widget _tag(String text) {
    return Container(
      width: 68,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFA1242F),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 8),
      ),
    );
  }
}
