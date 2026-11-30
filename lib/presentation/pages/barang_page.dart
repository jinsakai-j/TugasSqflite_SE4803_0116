import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflitemobile/model/barang.dart';
import 'package:sqflitemobile/presentation/controller/barang_controller.dart';

class BarangPage extends StatefulWidget {
  const BarangPage({super.key});

  @override
  State<BarangPage> createState() => _BarangPageState();
}

class _BarangPageState extends State<BarangPage> {
  final _formKey = GlobalKey<FormState>();
  final _nama = TextEditingController();
  final _harga = TextEditingController();
  final _stok = TextEditingController();
  int? _editingId;

  @override
  void dispose() {
    _nama.dispose();
    _harga.dispose();
    _stok.dispose();
    super.dispose();
  }

  String? _validasiAngka(String? value) {
    if (value == null || value.trim().isEmpty) return 'Wajib diisi';
    final angka = int.tryParse(value.trim());
    if (angka == null || angka < 0) return 'Harus berupa angka >= 0';
    return null;
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nama.clear();
    _harga.clear();
    _stok.clear();
    setState(() => _editingId = null);
  }

  void _isiForm(Barang barang) {
    _nama.text = barang.nama;
    _harga.text = barang.harga.toString();
    _stok.text = barang.stok.toString();
    setState(() => _editingId = barang.id);
  }

  Future<void> _simpan() async {
    if (!_formKey.currentState!.validate()) return;

    final controller = Get.find<BarangController>();
    final barang = Barang(
      id: _editingId,
      nama: _nama.text.trim(),
      harga: int.parse(_harga.text.trim()),
      stok: int.parse(_stok.text.trim()),
    );

    if (_editingId == null) {
      await controller.tambahBarang(barang);
    } else {
      await controller.ubahBarang(barang);
    }
    _resetForm();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<BarangController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Barang Home')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nama,
                    decoration: const InputDecoration(
                      labelText: 'Nama barang',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) => (value == null || value.trim().isEmpty)
                        ? 'Nama wajib diisi'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _harga,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Harga',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validasiAngka,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _stok,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Stok',
                      border: OutlineInputBorder(),
                    ),
                    validator: _validasiAngka,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _simpan,
                          icon: Icon(
                            _editingId == null ? Icons.add : Icons.save,
                          ),
                          label: Text(_editingId == null ? 'Tambah' : 'Update'),
                        ),
                      ),
                      if (_editingId != null) ...[
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _resetForm,
                            child: const Text('Batal'),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
          const Text('Daftar Barang'),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.listBarang.isEmpty) {
                return const Center(child: Text('Belum ada data'));
              }

              return ListView.builder(
                itemCount: controller.listBarang.length,
                itemBuilder: (context, index) {
                  final barang = controller.listBarang[index];
                  return Card(
                    child: ListTile(
                      title: Text(barang.nama),
                      subtitle: Text(
                        'Harga: ${barang.harga} • Stok: ${barang.stok}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () => _isiForm(barang),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => controller.hapusBarang(barang.id!),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
