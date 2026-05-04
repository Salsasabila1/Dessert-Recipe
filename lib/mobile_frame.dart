import 'package:flutter/material.dart';

// BAGIAN UKURAN FRAME
// Lebar ini membuat tampilan aplikasi tetap seperti layout mobile.
const double mobileFrameWidth = 430;

// BAGIAN FRAME MOBILE
// Widget ini membungkus halaman agar tetap berada di tengah layar.
class MobileFrame extends StatelessWidget {
  const MobileFrame({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: mobileFrameWidth),
        child: child,
      ),
    );
  }
}
