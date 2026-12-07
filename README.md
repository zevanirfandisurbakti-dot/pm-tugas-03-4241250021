# Tugas Rutin 3 - Kalkulator IP Semester

## Identitas

- Nama: Zevan Irfandi Surbakti
- NIM: 4241250021
- Kelas: PSIK24C

## Menjalankan Program

Jalankan perintah berikut dari folder proyek:

```powershell
dart pub get
dart run bin\pm_tugas_03_4241250021.dart
```

Masukkan nama mata kuliah, SKS (1-6), dan nilai huruf (A-E). Nama mata kuliah
kosong mengakhiri input. Data tidak valid dilewati dan program melanjutkan ke
mata kuliah berikutnya.

Untuk menguji dan menganalisis proyek:

```powershell
dart test
dart analyze
```

## Tangkapan Layar

Jalankan program dengan setidaknya satu input tidak valid dan simpan tangkapan
layar terminal sebagai `screenshots/sesi-kalkulator-ip.png`.

<img width="917" height="413" alt="image" src="https://github.com/user-attachments/assets/35b50c3c-15e5-48f8-8dd2-1eb6d059517f" />


## Penjelasan

Higher-order function digunakan untuk mengolah data mata kuliah. Pada
`hitungIp`, `fold` menerima closure untuk menjumlahkan total SKS dan total
mutu (SKS dikalikan bobot nilai), lalu keduanya digunakan untuk menghitung IP
tertimbang. Pada `cetakKhs`, `where` menyaring mata kuliah dengan bobot di
bawah 2, sedangkan `map` mengambil nama mata kuliah yang perlu diperbaiki.
Pengurutan KHS menggunakan `sort` dengan fungsi pembanding: bobot tertinggi
ditampilkan lebih dahulu, lalu nama mata kuliah digunakan sebagai urutan
pembanding jika bobotnya sama.

Validasi dilakukan sebelum data dimasukkan ke daftar. `validasiSks` menolak
SKS yang bukan angka 1-6, sementara `validasiNilai` memeriksa nilai A-E dan
`bobotNilai` memetakan nilai menjadi bobot 0-4. Kedua fungsi dapat melempar
`FormatException` jika data tidak valid. Di `main`, exception tersebut
ditangkap khusus dengan `on FormatException`. Pesan kesalahan ditampilkan dan
hanya data mata kuliah yang salah dilewati, sehingga program tetap berjalan
untuk input berikutnya.

## Penggunaan AI

Copilot SDK di VS Code digunakan untuk membantu memeriksa kesesuaian program
dengan persyaratan tugas, menyempurnakan implementasi, dan menyusun
dokumentasi.
