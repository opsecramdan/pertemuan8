import 'package:flutter/material.dart';

class Pertemuan1Page extends StatelessWidget {
  const Pertemuan1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pertemuan 1"),
        backgroundColor: Colors.blueAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            _sectionTitle("📱 Apa itu Flutter?"),
            _card(
              "Flutter adalah framework open-source dari Google yang digunakan untuk membuat aplikasi mobile, web, dan desktop dari satu codebase.\n\n"
              "Flutter menggunakan bahasa Dart dan memungkinkan developer membuat UI yang cepat, indah, dan responsif.",
            ),

            const SizedBox(height: 20),

            // KELEBIHAN
            _sectionTitle("✨ Kelebihan Flutter"),
            _cardList([
              "🔥 Hot Reload (langsung lihat perubahan)",
              "📱 Satu kode untuk Android & iOS",
              "🎨 UI fleksibel & modern",
              "⚡ Performa tinggi (native)",
            ]),

            const SizedBox(height: 20),

            // BAHASA
            _sectionTitle("💻 Bahasa yang digunakan"),
            _card(
              "Flutter menggunakan bahasa Dart.\n\n"
              "Dart mudah dipelajari, mirip dengan Java, JavaScript, dan C#.",
            ),

            const SizedBox(height: 20),

            // INSTALASI
            _sectionTitle("⚙️ Cara Install Flutter"),
            _cardList([
              "1. Download Flutter SDK dari flutter.dev",
              "2. Extract ke folder (misal: C:/flutter)",
              "3. Tambahkan ke PATH environment",
              "4. Install Android Studio / VS Code",
              "5. Install plugin Flutter & Dart",
              "6. Jalankan: flutter doctor",
            ]),

            const SizedBox(height: 20),

            // FLUTTER DOCTOR
            _sectionTitle("🔍 Cek Instalasi"),
            _card(
              "Gunakan perintah berikut di terminal:\n\nflutter doctor\n\n"
              "Pastikan semua checklist sudah ✔",
            ),

            const SizedBox(height: 30),

            // BUTTON
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text("Mulai Belajar Flutter"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Semangat belajar Flutter! 🚀"),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= WIDGET HELPER =================

  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _card(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Text(text, style: const TextStyle(fontSize: 14)),
    );
  }

  Widget _cardList(List<String> items) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: items
            .map(
              (e) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Text("• $e"),
              ),
            )
            .toList(),
      ),
    );
  }
}
