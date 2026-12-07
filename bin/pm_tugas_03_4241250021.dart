import 'dart:io';

import 'package:pm_tugas_03_4241250021/kalkulator_ip.dart';

void main() {
  final mataKuliah = <MataKuliah>[];

  print('KALKULATOR IP SEMESTER');
  print('Masukkan nama mata kuliah kosong untuk mengakhiri input.');

  while (true) {
    stdout.write('\nNama mata kuliah: ');
    final nama = stdin.readLineSync();
    if (nama == null || nama.trim().isEmpty) break;

    stdout.write('Jumlah SKS (1-6): ');
    final inputSks = stdin.readLineSync();
    stdout.write('Nilai huruf (A-E): ');
    final inputNilai = stdin.readLineSync();

    if (inputSks == null || inputNilai == null) {
      print('\nInput berakhir sebelum data mata kuliah selesai.');
      break;
    }

    try {
      mataKuliah.add(
        buatMataKuliah(nama: nama, inputSks: inputSks, inputNilai: inputNilai),
      );
      print('Mata kuliah berhasil ditambahkan.');
    } on FormatException catch (error) {
      print('Data dilewati: ${error.message}');
    }
  }

  if (mataKuliah.isEmpty) {
    print('\nBelum ada data mata kuliah yang valid.');
  }
  stdout.write(cetakKhs(mataKuliah));
}
