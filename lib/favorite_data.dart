import 'data_recipe.dart';

// BAGIAN PENYIMPANAN FAVORIT
// File ini dipakai untuk menyimpan data favorit sementara.
// Karena tidak memakai database, data favorit akan hilang saat aplikasi ditutup.

// List ini berisi resep yang sudah ditambahkan ke favorit.
List<Recipe> favoriteRecipes = [];

// Fungsi untuk mengecek apakah sebuah resep sudah ada di favorit.
bool isFavoriteRecipe(Recipe recipe) {
  return favoriteRecipes.any((favorite) => favorite.name == recipe.name);
}

// Fungsi untuk menambahkan resep ke favorit.
void addFavoriteRecipe(Recipe recipe) {
  if (!isFavoriteRecipe(recipe)) {
    favoriteRecipes.add(recipe);
  }
}

// Fungsi untuk menghapus resep dari favorit.
void removeFavoriteRecipe(Recipe recipe) {
  favoriteRecipes.removeWhere((favorite) => favorite.name == recipe.name);
}

// Fungsi untuk toggle favorit.
// Jika belum favorit, maka ditambahkan.
// Jika sudah favorit, maka dihapus.
void toggleFavoriteRecipe(Recipe recipe) {
  if (isFavoriteRecipe(recipe)) {
    removeFavoriteRecipe(recipe);
  } else {
    addFavoriteRecipe(recipe);
  }
}
