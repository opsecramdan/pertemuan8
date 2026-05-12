import 'package:flutter/material.dart';
import 'package:cherry_toast/cherry_toast.dart';

class BerandaPage extends StatefulWidget {
  final Function(String, String) onSave;

  const BerandaPage({super.key, required this.onSave});

  @override
  State<BerandaPage> createState() => _BerandaPageState();
}

class _BerandaPageState extends State<BerandaPage> {
  final TextEditingController summaryController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pertemuan 4',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
      ),
      backgroundColor: const Color(0xFFF3F0FA),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // INPUT CV
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: summaryController,
                      decoration: const InputDecoration(
                        labelText: 'Summary',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: experienceController,
                      decoration: const InputDecoration(
                        labelText: 'Experience',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),

              // SUBMIT
              ElevatedButton(
                onPressed: () {
                  widget.onSave(
                    summaryController.text,
                    experienceController.text,
                  );

                  CherryToast.success(
                    title: const Text('Submit berhasil!'),
                  ).show(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Submit'),
              ),
              const SizedBox(height: 8),

              // DELETE
              ElevatedButton(
                onPressed: () {
                  summaryController.clear();
                  experienceController.clear();

                  CherryToast.error(
                    title: const Text('Data dihapus!'),
                  ).show(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Delete'),
              ),
              const SizedBox(height: 8),

              // DIALOG
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Informasi'),
                      content: const Text(
                          'Ini adalah contoh dialog sederhana.'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Show Dialog'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}