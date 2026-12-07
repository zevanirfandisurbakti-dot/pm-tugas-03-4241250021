typedef MataKuliah = ({String nama, int sks, String nilai, int bobot});

String validasiNilai(String input) {
  final nilai = input.trim().toUpperCase();
  if (!const {'A', 'B', 'C', 'D', 'E'}.contains(nilai)) {
    throw FormatException('Nilai harus salah satu dari A, B, C, D, atau E.');
  }
  return nilai;
}

int bobotNilai(String nilai) {
  return switch (validasiNilai(nilai)) {
    'A' => 4,
    'B' => 3,
    'C' => 2,
    'D' => 1,
    'E' => 0,
    _ => throw const FormatException('Nilai tidak dikenali.'),
  };
}

int validasiSks(String input) {
  final sks = int.tryParse(input.trim());
  if (sks == null || sks < 1 || sks > 6) {
    throw const FormatException('SKS harus berupa angka dari 1 sampai 6.');
  }
  return sks;
}

MataKuliah buatMataKuliah({
  required String nama,
  required String inputSks,
  required String inputNilai,
}) {
  final namaBersih = nama.trim();
  if (namaBersih.isEmpty) {
    throw const FormatException('Nama mata kuliah tidak boleh kosong.');
  }

  return (
    nama: namaBersih,
    sks: validasiSks(inputSks),
    nilai: inputNilai.trim().toUpperCase(),
    bobot: bobotNilai(inputNilai),
  );
}

double hitungIp(List<MataKuliah> mataKuliah) {
  final totalSks = mataKuliah.fold<int>(0, (jumlah, mk) => jumlah + mk.sks);
  if (totalSks == 0) return 0;

  final totalBobot = mataKuliah.fold<int>(
    0,
    (jumlah, mk) => jumlah + mk.sks * mk.bobot,
  );
  return totalBobot / totalSks;
}

String tentukanPredikat(double ip) {
  if (ip >= 3.5) return 'Dengan Pujian';
  if (ip >= 3.0) return 'Memuaskan';
  if (ip >= 2.0) return 'Cukup';
  return 'Perlu Perbaikan';
}

List<MataKuliah> urutkanBerdasarkanNilai(List<MataKuliah> mataKuliah) {
  final hasil = List<MataKuliah>.of(mataKuliah);
  hasil.sort((a, b) {
    final perbandinganNilai = b.bobot.compareTo(a.bobot);
    if (perbandinganNilai != 0) return perbandinganNilai;
    return a.nama.compareTo(b.nama);
  });
  return hasil;
}

String formatIp(double ip) => ip.toStringAsFixed(2);

String cetakKhs(List<MataKuliah> mataKuliah, {bool urutkan = true}) {
  final daftar = urutkan
      ? urutkanBerdasarkanNilai(mataKuliah)
      : List<MataKuliah>.of(mataKuliah);
  final buffer = StringBuffer()
    ..writeln()
    ..writeln('KARTU HASIL STUDI (KHS)')
    ..writeln('=' * 66)
    ..writeln(
      '${'Mata Kuliah'.padRight(32)}'
      '${'SKS'.padLeft(5)}'
      '${'Nilai'.padLeft(8)}'
      '${'Bobot'.padLeft(9)}'
      '${'Mutu'.padLeft(10)}',
    )
    ..writeln('-' * 66);

  for (final mk in daftar) {
    buffer.writeln(
      '${mk.nama.padRight(32)}'
      '${mk.sks.toString().padLeft(5)}'
      '${mk.nilai.padLeft(8)}'
      '${mk.bobot.toString().padLeft(9)}'
      '${(mk.sks * mk.bobot).toString().padLeft(10)}',
    );
  }

  final ip = hitungIp(mataKuliah);
  buffer
    ..writeln('-' * 66)
    ..writeln(
      'Total SKS : ${mataKuliah.fold<int>(0, (total, mk) => total + mk.sks)}',
    )
    ..writeln('IP Semester : ${formatIp(ip)}')
    ..writeln('Predikat : ${tentukanPredikat(ip)}');

  final batasBobotPerbaikan = 2;
  final perluPerbaikan = mataKuliah
      .where((mk) => mk.bobot < batasBobotPerbaikan)
      .toList();
  if (perluPerbaikan.isEmpty) {
    buffer.writeln('Mata kuliah perlu diperbaiki : Tidak ada');
  } else {
    buffer.writeln(
      'Mata kuliah perlu diperbaiki : '
      '${perluPerbaikan.map((mk) => mk.nama).join(', ')}',
    );
  }

  return buffer.toString();
}
