// BAGIAN MODEL RESEP
// Class ini menentukan data apa saja yang dimiliki oleh satu resep.
class Recipe {
  const Recipe({
    required this.name,
    required this.category,
    required this.description,
    required this.image,
    required this.cookingTime,
    required this.serving,
    required this.difficulty,
    required this.ingredients,
    required this.steps,
    this.isRecommended = false,
  });

  final String name;
  final String category;
  final String description;
  final String image;
  final String cookingTime;
  final String serving;
  final String difficulty;
  final List<RecipeIngredient> ingredients;
  final List<RecipeStep> steps;
  final bool isRecommended;
}

// BAGIAN MODEL BAHAN
// Class ini menyimpan nama bahan dan jumlah yang dibutuhkan.
class RecipeIngredient {
  const RecipeIngredient(this.name, this.amount);

  final String name;
  final String amount;
}

// BAGIAN MODEL LANGKAH MEMASAK
// Class ini menyimpan judul langkah dan catatan detailnya.
class RecipeStep {
  const RecipeStep(this.title, this.notes);

  final String title;
  final List<String> notes;
}

// BAGIAN DATA RESEP
// List ini berisi semua resep yang ditampilkan di aplikasi.
const List<Recipe> recipes = [
  Recipe(
    name: 'Strawberry Panna Cotta',
    category: 'Milk-based',
    description:
        'Panna cotta lembut dengan rasa strawberry yang ringan dan segar.',
    image: 'assets/images/panacota.png',
    cookingTime: '15 min + 4h chill',
    serving: '3 - 4 People',
    difficulty: 'Easy',
    isRecommended: true,
    ingredients: [
      RecipeIngredient('Susu cair', '200 ml'),
      RecipeIngredient('Whipping cream', '200 ml'),
      RecipeIngredient('Gula', '3 sdm'),
      RecipeIngredient('Strawberry (haluskan/blender)', '150 gram'),
      RecipeIngredient('Gelatin bubuk', '1 sdt'),
      RecipeIngredient('Air putih (untuk gelatin)', '2 sdm'),
      RecipeIngredient('Vanilla extract', '1/2 sdt'),
    ],
    steps: [
      RecipeStep('Siapkan gelatin', [
        'Campurkan gelatin dengan air, diamkan 5-10 menit sampai mengembang',
      ]),
      RecipeStep('Haluskan strawberry', [
        'Blender strawberry sampai halus, boleh disaring agar lebih lembut',
      ]),
      RecipeStep('Panaskan campuran', [
        'Masukkan susu, whipping cream, dan gula ke dalam panci',
        'Panaskan dengan api kecil, jangan sampai mendidih',
      ]),
      RecipeStep('Campurkan semua', [
        'Tambahkan puree strawberry ke dalam campuran susu',
        'Masukkan gelatin dan vanilla',
        'Aduk sampai semua tercampur rata',
      ]),
      RecipeStep('Cetak & dinginkan', [
        'Tuang ke dalam gelas atau cetakan',
        'Simpan di kulkas selama 3-4 jam sampai set',
      ]),
    ],
  ),
  Recipe(
    name: 'Blueberry Cheesecake',
    category: 'Cheese desserts',
    description: 'Cheesecake creamy dengan topping blueberry manis dan segar.',
    image: 'assets/images/cheesecake.png',
    cookingTime: '35 min + chill',
    serving: '4 - 6 People',
    difficulty: 'Beginner friendly',
    isRecommended: true,
    ingredients: [
      RecipeIngredient('Cream cheese', '250 gram'),
      RecipeIngredient('Biskuit halus', '120 gram'),
      RecipeIngredient('Mentega cair', '60 gram'),
      RecipeIngredient('Gula', '4 sdm'),
      RecipeIngredient('Blueberry jam', 'secukupnya'),
      RecipeIngredient('Whipping cream', '100 ml'),
    ],
    steps: [
      RecipeStep('Buat base', [
        'Campur biskuit dan mentega, padatkan di loyang',
      ]),
      RecipeStep('Buat cream', [
        'Kocok cream cheese, gula, dan whipping cream sampai lembut',
      ]),
      RecipeStep('Dinginkan', [
        'Tuang ke base, beri topping, lalu simpan di kulkas',
      ]),
    ],
  ),
  Recipe(
    name: 'Brownies Cokelat',
    category: 'Chocolate-based',
    description: 'Brownies pekat dengan tekstur fudgy dan permukaan mengilap.',
    image: 'assets/images/brownies.png',
    cookingTime: '45 min',
    serving: '6 - 8 People',
    difficulty: 'Easy',
    ingredients: [
      RecipeIngredient('Dark chocolate', '150 gram'),
      RecipeIngredient('Mentega', '100 gram'),
      RecipeIngredient('Gula', '120 gram'),
      RecipeIngredient('Telur', '2 butir'),
      RecipeIngredient('Tepung terigu', '80 gram'),
    ],
    steps: [
      RecipeStep('Lelehkan cokelat', [
        'Campur cokelat dan mentega sampai licin',
      ]),
      RecipeStep('Aduk adonan', [
        'Masukkan gula, telur, dan tepung secara bertahap',
      ]),
      RecipeStep('Panggang', ['Panggang 25-30 menit sampai matang']),
    ],
  ),
  Recipe(
    name: 'Strawberry Sando',
    category: 'Milk-based',
    description: 'Sandwich dessert lembut berisi cream dan strawberry segar.',
    image: 'assets/images/sando.png',
    cookingTime: '20 min',
    serving: '2 People',
    difficulty: 'Easy',
    ingredients: [
      RecipeIngredient('Roti tawar', '4 lembar'),
      RecipeIngredient('Whipping cream', '150 ml'),
      RecipeIngredient('Gula halus', '2 sdm'),
      RecipeIngredient('Strawberry', '8 buah'),
    ],
    steps: [
      RecipeStep('Kocok cream', ['Kocok whipping cream dan gula sampai kaku']),
      RecipeStep('Susun sando', ['Isi roti dengan cream dan strawberry']),
      RecipeStep('Potong', ['Dinginkan sebentar lalu potong diagonal']),
    ],
  ),
  Recipe(
    name: 'Banana Dessert Cup',
    category: 'Milk-based',
    description: 'Dessert cup pisang dengan cream lembut dan remahan biskuit.',
    image: 'assets/images/banana.png',
    cookingTime: '25 min',
    serving: '3 People',
    difficulty: 'Beginner friendly',
    ingredients: [
      RecipeIngredient('Pisang', '2 buah'),
      RecipeIngredient('Biskuit remuk', '100 gram'),
      RecipeIngredient('Whipping cream', '150 ml'),
      RecipeIngredient('Susu kental manis', '2 sdm'),
    ],
    steps: [
      RecipeStep('Siapkan cream', [
        'Kocok cream dan susu kental sampai lembut',
      ]),
      RecipeStep('Layer cup', ['Susun biskuit, pisang, dan cream bergantian']),
      RecipeStep('Sajikan dingin', ['Masukkan kulkas sebelum disajikan']),
    ],
  ),
  Recipe(
    name: 'Cheese Ball',
    category: 'Cheese-based',
    description:
        'Cheese Balls adalah camilan gurih berbentuk bulat dengan tekstur luar crispy dan isi keju yang lumer di dalam.',
    image: 'assets/images/Cheese Balls.png',
    cookingTime: '30 min',
    serving: '3 People',
    difficulty: 'Easy',
    ingredients: [
      RecipeIngredient('Kentang rebus', '250 gram'),
      RecipeIngredient('Keju mozzarella', '100 gram'),
      RecipeIngredient('Telur', '1 butir'),
      RecipeIngredient('Tepung maizena', '2 sdm'),
      RecipeIngredient('Garam', 'secukupnya'),
      RecipeIngredient('Lada', 'secukupnya'),
      RecipeIngredient('Tepung panir', 'secukupnya'),
    ],
    steps: [
      RecipeStep('Buat adonan luar', [
        'Haluskan kentang rebus',
        'Campur kentang + tepung + bumbu',
      ]),
      RecipeStep('Tambahkan isian keju', [
        'Ambil adonan, isi keju di tengah kemudian bentuk bulat',
      ]),
      RecipeStep('Goreng', [
        'Celupkan adonan ke telur, kemudian baluri dengan tepung panir',
        'Setelah dibaluri tepung panir, kemudian goreng hingga matang',
      ]),
    ],
  ),
  Recipe(
    name: 'Chocolate Fudge',
    category: 'Chocolate based',
    description:
        'Chocolate Fudge adalah dessert coklat dengan tekstur padat, lembut, dan sedikit chewy, serta rasa coklat yang rich dan creamy.',
    image: 'assets/images/Chocolate Fudge.png',
    cookingTime: '10 min + 2 hour chill',
    serving: '3 - 4 People',
    difficulty: 'Beginner friendly',
    isRecommended: true,
    ingredients: [
      RecipeIngredient('Dark chocolate', '200 gram'),
      RecipeIngredient('Susu kental manis', '100 ml'),
      RecipeIngredient('Mentega', '1 sdm'),
    ],
    steps: [
      RecipeStep('Buat adonan', [
        'Lelehkan coklat + susu + mentega',
        'Aduk sampai halus',
      ]),
      RecipeStep('Dinginkan', [
        'Tuang ke loyang kecil',
        'lalu simpan di kulkas',
      ]),
      RecipeStep('Sajikan', [
        'Setelah coklat sudah jadi, keluarkan dari loyang dan potong sesuai selera',
      ]),
    ],
  ),
  Recipe(
    name: 'Ham & Cheese Pancake',
    category: 'Cheese based',
    description:
        'Ham & Cheese Pancake Stacks adalah pancake gurih yang disusun berlapis dengan isian ham dan keju leleh, menghasilkan kombinasi lembut, savory, dan creamy.',
    image: 'assets/images/ham cheese.png',
    cookingTime: '30 min',
    serving: '2 - 3 People',
    difficulty: 'Beginner friendly',
    isRecommended: true,
    ingredients: [
      RecipeIngredient('Tepung terigu', '200 gram'),
      RecipeIngredient('Telur', '1 butir'),
      RecipeIngredient('Susu', '250 ml'),
      RecipeIngredient('Baking powder', '1 sdt'),
      RecipeIngredient('Garam', 'secukupnya'),
      RecipeIngredient('Mentega cair', '1 sdm'),
      RecipeIngredient('Ham', '4-5 lembar'),
      RecipeIngredient('Keju mozzarela', '100 gr'),
    ],
    steps: [
      RecipeStep('Buat adonan', [
        'Campurkan tepung terigu, telur, susu, baking powder, garam, dan mentega cair',
        'Aduk sampai halus',
      ]),
      RecipeStep('Masak', [
        'Siapkan teflon',
        'Tuangkan adonan ke teflon, kemudian masak sampai kedua sisi matang',
      ]),
      RecipeStep('Susun pancake', [
        'Susun pancake dengan urutan pancake, kemudian beri selembar ham, kemudian beri selembar keju',
        'ulangi sampai menjadi beberpa tumpuk'
            'kemudian setelah selesai panaskan sebentar sampai keju meleleh',
      ]),
    ],
  ),
  Recipe(
    name: 'Chocolate Crepe Rolls',
    category: 'Chocolate based',
    description:
        'Chocolate Crepe Rolls adalah crepe tipis yang digulung dengan isian coklat lumer yang menghasilkan tekstur lembut di luar dan creamy di dalam.',
    image: 'assets/images/Chocolate Pancake Roll.png',
    cookingTime: '25 min',
    serving: '2 - 3 People',
    difficulty: 'Beginner friendly',
    isRecommended: true,
    ingredients: [
      RecipeIngredient('Tepung terigu', '150 gr'),
      RecipeIngredient('Chocolate', 'Secukupnya'),
      RecipeIngredient('Telur', '2 butir'),
      RecipeIngredient('Susu', '250 ml'),
      RecipeIngredient('Gula', '1 sdm'),
      RecipeIngredient('Mentega cair', '1 sdm'),
      RecipeIngredient('Garam', 'secukupnya'),
    ],
    steps: [
      RecipeStep('Buat adonan', [
        'Campurkan tepung terigu, telur, susu, gula, garam, dan mentega cair',
        'Aduk sampai halus',
      ]),
      RecipeStep('Masak', [
        'Siapkan teflon',
        'Tuangkan sedikit adonan ke teflon, untuk membuat crepe yang tipis',
        'kemudian masak sampai kedua sisi matang',
      ]),
      RecipeStep('Susun pancake', [
        'Oleskan coklat diatas crepe, kemudian gulung rapat',
        'kemudian setelah selesai tambahkan drizzle coklat sebagai toping',
      ]),
    ],
  ),
  Recipe(
    name: 'Cheese Sandwich',
    category: 'Cheese based',
    description:
        'Cheese Sandwich adalah roti panggang dengan isian keju leleh yang creamy, memiliki tekstur luar crispy dan dalam lembut.',
    image: 'assets/images/Cheese Sandwich.png',
    cookingTime: '15 min',
    serving: '2 People',
    difficulty: 'Beginner friendly',
    isRecommended: true,
    ingredients: [
      RecipeIngredient('Roti tawar', '4 lembar'),
      RecipeIngredient('Keju', '2 - 4 lembar'),
      RecipeIngredient('Telur', '2 butir'),
      RecipeIngredient('Mentega', '2 sdm'),
    ],
    steps: [
      RecipeStep('Susun roti', [
        'Oleskan roti dengan mentega',
        'Kemudian letakkan keju diantara 2 roti',
      ]),
      RecipeStep('Panggang roti', [
        'Panggang roti di teflon sampai kedua sisi berubah warna menjadi golden brown',
      ]),
      RecipeStep('Sajikan', ['Potong sesuai selera, dan sajikan']),
    ],
  ),
  Recipe(
    name: 'Chocolate Tart',
    category: 'Chocolate based',
    description:
        'Chocolate Tart adalah dessert dengan kulit tart renyah (crust) dan isian ganache coklat yang lembut, creamy, dan sedikit lumer',
    image: 'assets/images/tart.png',
    cookingTime: '40 min + 1 hour chill',
    serving: '3 - 4 People',
    difficulty: 'medium',
    isRecommended: true,
    ingredients: [
      RecipeIngredient('tepung terigu', '150 gram'),
      RecipeIngredient('coklat bubuk', '25 gram'),
      RecipeIngredient('Dark chocolate', '200 gram'),
      RecipeIngredient('Whipping cream', '150 gram'),
      RecipeIngredient('Mentega', '75 gram'),
      RecipeIngredient('Gula halus', '40 gram'),
      RecipeIngredient('Kuning telur', '1 butir'),
    ],
    steps: [
      RecipeStep('Buat adonan', [
        'Campurkan tepung terigu, coklat bubuk, mentega, gula halus, dan kuning telur',
        'Aduk sampai halus dan cetak ke loyang kecil',
        'Setelah itu panggang sampai matang',
      ]),
      RecipeStep('Buat ganache', [
        'Lelehkan coklat dan cream',
        'Aduk hingga rata',
      ]),
      RecipeStep('Tuangkan ganache', [
        'Setelah tart matang, tuangkan saus coklat atau ganache ke dalam tart',
        'Dinginkan sampai ganache set sempurna',
      ]),
      RecipeStep('Sajikan', ['Setelah ganache set sempurna, kemudian sajikan']),
    ],
  ),
];
