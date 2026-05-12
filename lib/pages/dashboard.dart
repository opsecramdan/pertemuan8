import 'package:flutter/material.dart';
import 'package:profile/pertemuan/pertemuan1.dart';
import 'package:profile/pertemuan/pertemuan2.dart';
import 'package:profile/pertemuan/pertemuan3.dart';
import 'package:profile/pertemuan/pertemuan4.dart';
import 'package:profile/pertemuan/pertemuan5.dart';
import 'package:profile/pertemuan/pertemuan6.dart';
import 'package:profile/pertemuan/pertemuan7.dart';
import 'package:profile/pertemuan/pertemuan8.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key});

  final List<Map<String, dynamic>> menuItems = [
    {
      "title": "Pertemuan 1",
      "icon": Icons.school, // belajar / pengenalan
      "color": Colors.orange,
      "page": Pertemuan1Page(),
    },

    {
      "title": "Pertemuan 2",
      "icon": Icons.view_column, // Column & Row
      "color": Colors.blue,
      "page": rowandbutton(),
    },

    {
      "title": "Pertemuan 3",
      "icon": Icons.assignment, // Form input
      "color": Colors.green,
      "page": ProdukForm(),
    },

    {
      "title": "Pertemuan 4",
      "icon": Icons.notifications, // Toast & Dialog
      "color": Colors.purple,
      "page": BerandaPage(),
    },

    {
      "title": "Pertemuan 5",
      "icon": Icons.list_alt, // ListView
      "color": Colors.orange,
      "page": Pertemuan5Page(),
    },

    {
      "title": "Pertemuan 6",
      "icon": Icons.check_box, // Checkbox
      "color": Colors.teal,
      "page": CheckboxPage(),
    },

    {
      "title": "Pertemuan 7",
      "icon": Icons.radio_button_checked, // Radio Button
      "color": Colors.indigo,
      "page": RadiobuttonPage(),
    },

    {
      "title": "Pertemuan 8",
      "icon": Icons.radio_button_checked, // Radio Button
      "color": Colors.indigo,
      "page": AutocompletespinPage(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          "Dashboard",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: GridView.builder(
          itemCount: menuItems.length,

          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            childAspectRatio: 1,
          ),

          itemBuilder: (context, index) {
            final item = menuItems[index];

            return _buildMenuCard(
              context,
              title: item["title"],
              icon: item["icon"],
              color: item["color"],
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item["page"]),
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 5,

      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),

        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: color.withOpacity(.1),
                  shape: BoxShape.circle,
                ),

                child: Icon(icon, size: 40, color: color),
              ),

              const SizedBox(height: 15),

              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
