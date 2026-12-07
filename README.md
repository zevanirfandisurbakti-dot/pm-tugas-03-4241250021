# Tugas Rutin 3 - Kalkulator IP Semester

## Identitas

- Nama: Zevan Irfandi Surbakti
- NIM: 4241250021
- Kelas: PSIK24C

Untuk menguji dan menganalisis proyek:

```powershell
dart test
dart analyze
```
<img width="451" height="113" alt="image" src="https://github.com/user-attachments/assets/be68b3c7-bd8c-477b-a503-c25b613cb2e8" />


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
