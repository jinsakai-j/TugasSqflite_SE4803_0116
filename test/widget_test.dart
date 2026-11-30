import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:sqflitemobile/data/repo/barang_repo.dart';
import 'package:sqflitemobile/model/barang.dart';
import 'package:sqflitemobile/presentation/controller/barang_controller.dart';
import 'package:sqflitemobile/presentation/pages/barang_page.dart';

class _FakeBarangRepo implements BarangRepo {
  final List<Barang> _data;

  _FakeBarangRepo({List<Barang>? data}) : _data = data ?? <Barang>[];

  @override
  Future<List<Barang>> getAll() async => List.unmodifiable(_data);

  @override
  Future<int> insert(Barang barang) async {
    _data.add(barang.copyWith(id: _data.length + 1));
    return 1;
  }

  @override
  Future<int> update(Barang barang) async {
    final index = _data.indexWhere((item) => item.id == barang.id);
    if (index == -1) return 0;
    _data[index] = barang;
    return 1;
  }

  @override
  Future<int> delete(int id) async {
    final before = _data.length;
    _data.removeWhere((item) => item.id == id);
    return before - _data.length;
  }
}

void main() {
  setUp(() => Get.reset());
  tearDown(() => Get.reset());

  testWidgets('BarangPage menampilkan data dari repo', (tester) async {
    Get.put<BarangRepo>(
      _FakeBarangRepo(
        data: [
          Barang(id: 1, nama: 'Meja', harga: 250000, stok: 4),
        ],
      ),
    );
    Get.put(BarangController(repo: Get.find<BarangRepo>()));

    await tester.pumpWidget(const GetMaterialApp(home: BarangPage()));
    await tester.pumpAndSettle();

    expect(find.text('Meja'), findsOneWidget);
    expect(find.text('Harga: 250000 • Stok: 4'), findsOneWidget);
  });

  testWidgets('BarangPage menampilkan pesan saat data kosong', (tester) async {
    Get.put<BarangRepo>(_FakeBarangRepo());
    Get.put(BarangController(repo: Get.find<BarangRepo>()));

    await tester.pumpWidget(const GetMaterialApp(home: BarangPage()));
    await tester.pumpAndSettle();

    expect(find.text('Belum ada data'), findsOneWidget);
  });
}
