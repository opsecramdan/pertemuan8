import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';
import 'package:profile/pages/profile.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: BerandaPage());
  }
}

////////////////////////////////////////////////////////////
/// ================= BERANDA =================
////////////////////////////////////////////////////////////

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pertemuan 4"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // SUBMIT
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText(
                    "Apakah kamu ingin menambahkan data",
                  ),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      title: Text("Berhasil menambahkan data!"),
                    ).show(context);

                    Navigator.pop(context);
                  },
                );
              },
              child: _button("Submit", Colors.green),
            ),

            SizedBox(height: 10),

            // DELETE
            InkWell(
              onTap: () {
                SimpleAlertDialog.show(
                  context,
                  title: AlertTitleText("Apakah kamu yakin?"),
                  content: AlertContentText("Apakah kamu ingin menghapus data"),
                  onConfirmButtonPressed: (ctx) {
                    CherryToast.success(
                      title: Text("Berhasil menghapus data!"),
                    ).show(context);

                    Navigator.pop(context);
                  },
                );
              },
              child: _button("Delete", Colors.red),
            ),

            SizedBox(height: 10),

            // ALERT DIALOG
            InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text("Alert Dialog"),
                    content: Text("Ini Alert Dialog"),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text("Tutup"),
                      ),
                    ],
                  ),
                );
              },
              child: _button("Show Dialog", Colors.grey),
            ),

            SizedBox(height: 20),

            // KE PROFILE
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfilePage()),
                );
              },
              child: Text("Ke Profile"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _button(String text, Color color) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: TextStyle(color: Colors.white)),
    );
  }
}

////////////////////////////////////////////////////////////
/// ================= PROFILE =================
////////////////////////////////////////////////////////////
