import 'package:flutter/material.dart';
import 'home_page.dart';
import 'mobile_frame.dart';

// BAGIAN WARNA GLOBAL
// Warna utama aplikasi.
const Color sweetRed = Color(0xFF98001F);
const Color sweetDeepRed = Color(0xFF8D001F);
const Color sweetCream = Color(0xFFFFFAFA);
const Color sweetCard = Color(0xFFFFF5E7);

// BAGIAN HALAMAN WELCOME
// Halaman pertama yang muncul sebelum masuk ke HomePage.
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: MobileFrame(
        child: Stack(children: [_backgroundImage(), _bottomPanel(context)]),
      ),
    );
  }

  // BAGIAN BACKGROUND
  // Menampilkan gambar latar halaman welcome.
  Widget _backgroundImage() {
    return Positioned.fill(
      child: Image.asset(
        'assets/images/welcome-bg.png',
        fit: BoxFit.cover,
        alignment: Alignment.topCenter,
      ),
    );
  }

  // BAGIAN PANEL BAWAH
  // Panel berisi judul, deskripsi, dan tombol mulai.
  Widget _bottomPanel(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(24, 64, 24, 42),
        decoration: const BoxDecoration(
          color: sweetCream,
          borderRadius: BorderRadius.vertical(top: Radius.elliptical(480, 115)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _titleText(),
            const SizedBox(height: 18),
            _descriptionText(),
            const SizedBox(height: 32),
            _startButton(context),
          ],
        ),
      ),
    );
  }

  // BAGIAN JUDUL
  Widget _titleText() {
    return const Text(
      'Welcome to Sweetly',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: sweetRed,
        fontSize: 28,
        fontWeight: FontWeight.w900,
        height: 1,
      ),
    );
  }

  // BAGIAN DESKRIPSI
  Widget _descriptionText() {
    return const Text(
      'Temukan berbagai resep dessert yang manis,\n'
      'dari kue klasik hingga hidangan modern yang\n'
      'mudah dibuat di rumah.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: sweetRed,
        fontSize: 15,
        height: 1.45,
        fontWeight: FontWeight.w400,
      ),
    );
  }

  // BAGIAN TOMBOL MULAI
  // Tombol ini membawa user ke halaman HomePage.
  Widget _startButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (_) => const HomePage()),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: sweetRed,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        child: const Text(
          'Get Started',
          style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
