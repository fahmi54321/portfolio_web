# Checklist Data yang Belum Lengkap

Isi bagian setelah tanda `→` lalu centang `[x]`. Setelah itu data dipindahkan ke `assets/data/id/` **dan** `assets/data/en/`.
Sumber daftar ini: field `todo` di JSON dan cek otomatis (gambar/tautan kosong).

## A. Screenshot yang belum ada (tampil placeholder)

Simpan di `assets/images/projects/<id>/1.jpg, 2.jpg, ...` (lebar 300–700 px, tanpa data pribadi/kredensial).

| Centang | id proyek                  | Perlu                                                | Status                 |
| ------- | -------------------------- | ---------------------------------------------------- | ---------------------- |
| [x]     | dwp-berdaya-ess (featured) | 3 screenshot                                         | sudah ada (cek 29 Des) |
| [x]     | dishub-parkir (featured)   | 3 screenshot                                         | sudah ada (cek 29 Des) |
| [x]     | e-nusantara (featured)     | 3 screenshot                                         | sudah ada (cek 29 Des) |
| [x]     | surabaya-tax (featured)    | 3 screenshot                                         | sudah ada                    |
| [x]     | posko-inventori            | 1 screenshot                                         | sudah ada (cek 29 Des) |
| [x]     | posko-bojonegoro           | 1 screenshot (atau hapus proyek, kontribusi minimal) | sudah ada (cek 29 Des) |
| [x]     | posko-inventori-bojonegoro | 1 screenshot                                         | sudah ada (cek 29 Des) |
| [x]     | wika-monitoring            | 1 screenshot                                         | sudah ada (cek 29 Des) |
| [x]     | pgn-jaringan-gas           | 1 screenshot                                         | sudah ada (cek 29 Des) |
| [x]     | bea-cukai                  | 1 screenshot (atau tanpa gambar, instansi)           | sudah ada (cek 29 Des) |

## B. Tautan store / verifikasi

| Centang | Item                                                                                   | Isi                                                                                                            |
| ------- | -------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------- |
| [ ]     | e-nusantara: tautan Play Store / App Store                                             | →                                                                                                              |
| [ ]     | usulan-jalan: tautan Google Play (App Store sudah ada, belum diverifikasi)             | https://apps.apple.com/id/app/usulan-jalan/id6560107508                                                        |
| [ ]     | Profil: tautan CV Drive sudah publik?                                                  | → ya / tidak                                                                                                   |
| [x]     | Ebook seri ke-3: bagian 1 dan 2 memakai tautan sama (`m7n5k0ekwmq2`), mana yang benar? | bagian 1 = https://lynk.id/fahmiabdulaziz/ggo8k6ozoq5q, bagian 2 = https://lynk.id/fahmiabdulaziz/m7n5k0ekwmq2 |
| [x]     | Ebook: tautan lynk.id masih `http://`, ganti ke `https://` jika bisa                   | https://lynk.id/fahmiabdulaziz                                                                                 |
| [x]     | Ebook: jumlah total 26 bagian sudah cocok dengan lynk.id?                              | oke                                                                                                            |

## C. Sertifikat

Gambar di `assets/images/certificates/<nama>.jpg`, lalu isi `image` di `certificates.json`. Tautan verifikasi di field `url` (opsional).

| Centang | Sertifikat                                             | Gambar | URL verifikasi                                                                        |
| ------- | ------------------------------------------------------ | ------ | ------------------------------------------------------------------------------------- |
| [x]     | Flutter & Dart – The Complete Guide [2025]             | →      | assets/images/certificates/ flutter-dart-the-complete-guide.jpg                       |
| [x]     | Flutter Bloc Essential Course                          | →      | assets/images/certificates/flutter-bloc-essential-course.jpg                          |
| [x]     | Dependency Injection in Android with Dagger 2 and Hilt | →      | assets/images/certificates/dependency-injection-in-android-with-dagger-2-and-hilt.jpg |
| [ ]     | 11 sertifikat lain (sudah ada gambar)                  | sudah  | →                                                                                     |

## D. Keputusan / konfirmasi nama dan fakta

| Centang | Pertanyaan                                                                                                           | Jawaban           |
| ------- | -------------------------------------------------------------------------------------------------------------------- | ----------------- |
| [ ]     | rindu: nama proyek "E-Industri" atau "Inkos"?                                                                        | E-Industri        |
| [x]     | dishub-parkir: nama klien resmi (sekarang "Dishub Surabaya")                                                         | iya               |
| [x]     | dlh-perantingan: nama lengkap klien (sekarang "DLH")                                                                 | iya               |
| [x]     | dishub-parkir-retribusi: periode, peran, nama resmi                                                                  | sudah sesuai      |
| [ ]     | imeco: versi Flutter (lama: 3.3.5)                                                                                   | →                 |
| [ ]     | surabaya-tax: peran modul Pajak ABT dan status fase lanjutan                                                         | →                 |
| [ ]     | ess-energeek: tanggal, tim, migrasi dari Provider+GetX                                                               | →                 |
| [ ]     | ksi-ess: pembagian periode (sebelum Sep 2025 / sejak awal 2026)                                                      | →                 |
| [ ]     | e-office-ksi: detail fase konversi                                                                                   | →                 |
| [ ]     | dwp-berdaya-ess: interceptor, Crashlytics, BigQuery, enkripsi                                                        | → benar / koreksi |
| [ ]     | dishub-pad-terminal: peran dan "XML, Retrofit"                                                                       | →                 |
| [ ]     | wms-manajemen-asset: periode (situs: Jul – Okt 2024)                                                                 | →                 |
| [ ]     | wms-alat-berat: peran rekan tim (Senior Mobile Developer)                                                            | →                 |
| [ ]     | usulan-jalan: tautan App Store memang untuk "Usulan Jalan"?                                                          | →                 |
| [ ]     | 5 proyek ML (prediksi-gaji, -keuntungan, -asuransi, fashion-mnist, food-vision): versi Python dan model sudah benar? | →                 |
| [ ]     | bea-cukai: tampilkan atau tidak?                                                                                     | →                 |

## E. Profil dan pendidikan

| Centang | Item                                                          | Isi                                       |
| ------- | ------------------------------------------------------------- | ----------------------------------------- |
| [ ]     | Tanggal pendidikan (`experience.json`, education[0])          | → mulai: ... selesai: ...                 |
| [x]     | Foto profil: ganti ke baju polos? (sekarang seragam Energeek) | → ganti : assets/images/profile/image.png |
| [x]     | Skill: tambah MVVM, Anaconda, Spyder, Jupyter?                | → ya                                      |

## Catatan

- Sebelum rilis: ubah ke `en/` dengan terjemahan yang sama.
- Lihat semua catatan asli di aplikasi: `flutter run -d chrome --dart-define=SHOW_TODO=true`.
- Cek akhir: `flutter test` (memeriksa id/en sinkron).
