import 'package:flutter/material.dart';
import 'data_recipe.dart';
import 'detail_page.dart';
import 'favorite_data.dart';
import 'mobile_frame.dart';
import 'welcome_page.dart';

// BAGIAN HALAMAN FAVORIT
// Halaman ini menampilkan resep yang sudah ditandai favorit.
class FavoritePage extends StatefulWidget {
  const FavoritePage({super.key});

  @override
  State<FavoritePage> createState() => _FavoritePageState();
}

class _FavoritePageState extends State<FavoritePage> {
  @override
  Widget build(BuildContext context) {
    // BAGIAN STRUKTUR HALAMAN
    // LayoutBuilder dipakai agar tinggi halaman tetap mengikuti ukuran layar.
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: MobileFrame(
          child: LayoutBuilder(
            builder: (context, ukuranLayar) {
              return Container(
                width: double.infinity,
                height: ukuranLayar.maxHeight,
                color: sweetCream,
                child: SingleChildScrollView(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: ukuranLayar.maxHeight,
                    ),
                    child: Column(
                      children: [
                        _header(),
                        const SizedBox(height: 24),
                        _title(),
                        const SizedBox(height: 14),
                        if (favoriteRecipes.isEmpty) _emptyText(),
                        if (favoriteRecipes.isNotEmpty)
                          for (final recipe in favoriteRecipes)
                            _favoriteCard(recipe),
                        const SizedBox(height: 34),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  // BAGIAN HEADER
  // Berisi tombol kembali dan logo aplikasi.
  Widget _header() {
    return Container(
      width: double.infinity,
      height: 118,
      color: sweetRed,
      child: Row(
        children: [
          const SizedBox(width: 12),
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 24,
            ),
          ),
          const Spacer(),
          Image.asset(
            'assets/images/logo-w.png',
            width: 150,
            fit: BoxFit.contain,
          ),
          const Spacer(),
          const SizedBox(width: 56),
        ],
      ),
    );
  }

  // BAGIAN JUDUL
  // Judul halaman Favorite Recipe.
  Widget _title() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: Text(
          'Favorite Recipe',
          style: TextStyle(
            color: sweetRed,
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  // BAGIAN TEKS KOSONG
  // Muncul saat belum ada resep yang masuk favorit.
  Widget _emptyText() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: SizedBox(
        width: double.infinity,
        child: Text(
          'Belum ada resep favorit.',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
      ),
    );
  }

  // BAGIAN CARD FAVORIT
  // Card untuk menampilkan satu resep favorit.
  Widget _favoriteCard(Recipe recipe) {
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
        height: 128,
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
                width: 92,
                height: 108,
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
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    recipe.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    recipe.difficulty,
                    style: const TextStyle(
                      color: Color(0xFFA1242F),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            _removeFavoriteButton(recipe),
          ],
        ),
      ),
    );
  }

  // BAGIAN TOMBOL HAPUS FAVORIT
  // Tombol love ini menghapus resep dari daftar favorit.
  Widget _removeFavoriteButton(Recipe recipe) {
    return GestureDetector(
      onTap: () {
        setState(() {
          removeFavoriteRecipe(recipe);
        });
      },
      child: Container(
        width: 32,
        height: 28,
        decoration: BoxDecoration(
          color: const Color(0xFFA1242F),
          borderRadius: BorderRadius.circular(4),
        ),
        child: const Icon(Icons.favorite, color: Colors.white, size: 16),
      ),
    );
  }
}
