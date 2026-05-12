import 'package:flutter/material.dart';

// ================= FORM =================
class ProdukForm extends StatefulWidget {
  @override
  _ProdukFormState createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Produk')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _textboxKode(),
            _textboxNama(),
            _textboxHarga(),
            SizedBox(height: 20),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }

  // ================= TEXTFIELD =================
  Widget _textboxKode() {
    return TextField(
      decoration: InputDecoration(labelText: "Kode Produk"),
      controller: _kodeController,
    );
  }

  Widget _textboxNama() {
    return TextField(
      decoration: InputDecoration(labelText: "Nama Produk"),
      controller: _namaController,
    );
  }

  Widget _textboxHarga() {
    return TextField(
      decoration: InputDecoration(labelText: "Harga Produk"),
      controller: _hargaController,
      keyboardType: TextInputType.number,
    );
  }

  // ================= BUTTON =================
  Widget _tombolSimpan() {
    return ElevatedButton(
      child: Text('Simpan'),
      onPressed: () {
        String kode = _kodeController.text;
        String nama = _namaController.text;
        int harga = int.tryParse(_hargaController.text) ?? 0;

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ProdukDetail(kodeProduk: kode, namaProduk: nama, harga: harga),
          ),
        );
      },
    );
  }
}

// ================= DETAIL =================
class ProdukDetail extends StatelessWidget {
  final String kodeProduk;
  final String namaProduk;
  final int harga;

  ProdukDetail({
    required this.kodeProduk,
    required this.namaProduk,
    required this.harga,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Detail Produk")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Kode Produk : $kodeProduk"),
            Text("Nama Produk : $namaProduk"),
            Text("Harga : $harga"),
          ],
        ),
      ),
    );
  }
}
