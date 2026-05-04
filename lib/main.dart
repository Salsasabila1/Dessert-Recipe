import 'package:flutter/material.dart';
import 'welcome_page.dart';

// BAGIAN START APLIKASI
// Fungsi main adalah pintu masuk pertama saat aplikasi dijalankan.
void main() {
  runApp(const MyApp());
}

// BAGIAN ROOT APLIKASI
// MyApp mengatur tema utama dan halaman pertama yang ditampilkan.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sweetly',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: sweetCream,
        colorScheme: ColorScheme.fromSeed(seedColor: sweetRed),
        useMaterial3: true,
      ),
      home: const WelcomePage(),
    );
  }
}
