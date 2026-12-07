import 'package:pm_tugas_03_4241250021/kalkulator_ip.dart';
import 'package:test/test.dart';

void main() {
  group('validasi dan pembuatan data mata kuliah', () {
    test(
      'menerima SKS batas bawah/atas dan nilai tanpa membedakan kapital',
      () {
        expect(validasiSks('1'), 1);
        expect(validasiSks('6'), 6);
        expect(
          buatMataKuliah(
            nama: 'Pemrograman Mobile',
            inputSks: '3',
            inputNilai: 'a',
          ),
          (nama: 'Pemrograman Mobile', sks: 3, nilai: 'A', bobot: 4),
        );
      },
    );

    test('menolak SKS di luar rentang dan nilai yang tidak dikenal', () {
      expect(() => validasiSks('0'), throwsFormatException);
      expect(() => validasiSks('7'), throwsFormatException);
      expect(() => validasiSks('abc'), throwsFormatException);
      expect(validasiNilai('a'), 'A');
      expect(() => bobotNilai('F'), throwsFormatException);
      expect(() => validasiNilai('F'), throwsFormatException);
    });

    test('menolak nama mata kuliah kosong', () {
      expect(
        () => buatMataKuliah(nama: '  ', inputSks: '3', inputNilai: 'B'),
        throwsFormatException,
      );
    });
  });

  group('perhitungan IP dan predikat', () {
    final data = [
      buatMataKuliah(
        nama: 'Pemrograman Mobile',
        inputSks: '3',
        inputNilai: 'A',
      ),
      buatMataKuliah(nama: 'Basis Data', inputSks: '2', inputNilai: 'B'),
    ];

    test('menghitung IP dengan pembobotan SKS', () {
      expect(hitungIp(data), closeTo(3.6, 0.0001));
      expect(hitungIp([]), 0);
    });

    test('menentukan predikat berdasarkan ambang IP', () {
      expect(tentukanPredikat(3.5), 'Dengan Pujian');
      expect(tentukanPredikat(3.0), 'Memuaskan');
      expect(tentukanPredikat(2.0), 'Cukup');
      expect(tentukanPredikat(1.99), 'Perlu Perbaikan');
    });
  });

  test('mengurutkan KHS dari bobot nilai tertinggi tanpa mengubah input', () {
    final data = [
      buatMataKuliah(nama: 'Basis Data', inputSks: '3', inputNilai: 'C'),
      buatMataKuliah(nama: 'Algoritma', inputSks: '3', inputNilai: 'A'),
      buatMataKuliah(nama: 'Jaringan', inputSks: '2', inputNilai: 'B'),
    ];

    final hasil = urutkanBerdasarkanNilai(data);

    expect(hasil.map((mk) => mk.nama), ['Algoritma', 'Jaringan', 'Basis Data']);
    expect(data.first.nama, 'Basis Data');
  });

  test('KHS melaporkan mata kuliah dengan bobot di bawah dua', () {
    final data = [
      buatMataKuliah(nama: 'Algoritma', inputSks: '3', inputNilai: 'A'),
      buatMataKuliah(nama: 'Matematika', inputSks: '2', inputNilai: 'D'),
    ];

    final khs = cetakKhs(data);

    expect(khs, contains('Mata kuliah perlu diperbaiki : Matematika'));
    expect(khs, contains('IP Semester : 2.80'));
  });
}
