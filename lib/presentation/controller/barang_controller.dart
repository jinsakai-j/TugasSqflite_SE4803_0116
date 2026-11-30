import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sqflitemobile/data/repo/barang_repo.dart';
import 'package:sqflitemobile/model/barang.dart';

class BarangController extends GetxController {
  final BarangRepo repo;

  BarangController({required this.repo});

  var listBarang = <Barang>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    getBarang();
  }

  Future<void> getBarang() async {
    try {
      isLoading.value = true;
      listBarang.value = await repo.getAll();
    } catch (e) {
      Get.snackbar('Error', 'Error, $e', backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> tambahBarang(Barang barang) async {
    try {
      await repo.insert(barang);
      await getBarang();
      Get.snackbar(
        'Success',
        'Data ${barang.nama} berhasil ditambahkan',
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar('Error', 'Error, $e', backgroundColor: Colors.red);
    }
  }

  Future<void> ubahBarang(Barang barang) async {
    try {
      await repo.update(barang);
      await getBarang();
      Get.snackbar(
        'Success',
        'Data ${barang.nama} berhasil diubah',
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar('Error', 'Error, $e', backgroundColor: Colors.red);
    }
  }

  Future<void> hapusBarang(int id) async {
    try {
      await repo.delete(id);
      await getBarang();
      Get.snackbar(
        'Success',
        'Data berhasil dihapus',
        backgroundColor: Colors.green,
      );
    } catch (e) {
      Get.snackbar('Error', 'Error, $e', backgroundColor: Colors.red);
    }
  }
}
