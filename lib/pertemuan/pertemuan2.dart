import 'package:flutter/material.dart';

// ================= MENU =================
class rowandbutton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pertemuan 2")),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // BUTTON COLUMN
          ElevatedButton(
            child: Text("Ke Column"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ColumnWidgetPage()),
              );
            },
          ),

          SizedBox(height: 20),

          // BUTTON ROW
          ElevatedButton(
            child: Text("Ke Row"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => RowWidgetPage()),
              );
            },
          ),

          SizedBox(height: 20),

          // ✅ BUTTON HELLO WORLD (TAMBAHAN)
          ElevatedButton(
            child: Text("Hello World"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => HelloWorldPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class HelloWorldPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hello World")),
      body: Center(child: Text("Hello World")),
    );
  }
}

//Halaman ROW
class RowWidgetPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Widget Row')),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Text('Row 1'), Text('Row 2'), Text('Row 3'), Text('Row 4')],
      ),
    );
  }
}

// HALAMAN COLUMN
class ColumnWidgetPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Widget Column')),
      body: Column(
        children: [
          Text('Kolom 1'),
          Text('Kolom 2'),
          Text('Kolom 3'),
          Text('Kolom 4'),
        ],
      ),
    );
  }
}
