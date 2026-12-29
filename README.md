# Portfolio Web (Flutter Web)

Website portofolio pribadi Fahmi Abdul Aziz. Data statis (JSON), tanpa backend. Lima bagian: **Saya, Resume, Portofolio (+ detail per proyek), Ebook, Sertifikasi**.

- Flutter 3.41.6 (lihat `.fvmrc`), Dart 3.11. Dependensi: `provider`, `go_router`, `url_launcher`. Font Inter dan Space Grotesk dibundel (tanpa CDN).
- Strategi URL hash (`/#/portfolio/e-office-ksi`) agar jalan di hosting statis mana pun tanpa rewrite.

## Menjalankan lokal
```bash
export PATH="$HOME/fvm/versions/3.41.6/bin:$PATH"   # atau: fvm flutter ...
flutter pub get
flutter run -d chrome
flutter run -d chrome --dart-define=SHOW_TODO=true   # tampilkan catatan TODO/konfirmasi dari JSON
```
Cek kualitas: `dart format lib test && flutter analyze && flutter test`

## Struktur
```
lib/
  main.dart                  entry point (Provider + PortfolioApp)
  app/                       app.dart (tema), router.dart (go_router), intro_gate.dart (layar pembuka)
  resource/                  color_source, text_source, dimens (radius/spacing/responsive), motion, strings, asset_source
  model/                     profile, experience, skills, project, ebook, certificate, link_item
  data/                      portfolio_repository (baca JSON), portfolio_data
  provider/                  portfolio_provider
  util/                      launcher (buka URL), icon_map
  widget/                    komponen reusable: reveal, pressable, app_button, phone_frame, lightbox, ...
  page/                      shell/ (nav, footer, page_scaffold), home/, resume/, portfolio/, project_detail/, ebook/, certificate/
assets/
  data/id/*.json, data/en/*.json   SEMUA konten, satu folder per bahasa (edit di sini)
  images/projects/<id>/N.jpg screenshot proyek
  images/ebooks/, certificates/, profile/
```
Pola mengikuti project referensi (`resource/`, `model/`, `provider/`, `widget/`, `page/<fitur>/`), disederhanakan: tanpa get_it/dio/freezed karena data statis.

## Dua bahasa (Indonesia dan Inggris)
- Konten ada di dua folder dengan nama file dan struktur yang **sama**: `assets/data/id/` dan `assets/data/en/`. Teks antarmuka (menu, label, tombol) ada di `lib/resource/strings.dart` (`AppStrings.id` dan `AppStrings.en`).
- Bahasa awal mengikuti bahasa browser (selain `en`, dipakai Indonesia). Pilihan lewat tombol ID | EN di navigasi disimpan di localStorage browser.
- Saat mengubah konten, ubah **kedua** folder. Field non-teks (`id`, `tier`, `platform`, `roleType`, `images`, `links`, `url`, versi) harus identik; `flutter test` memeriksanya.
- Label kontak di `profile.json` (`Email`, `WhatsApp`, `LinkedIn`) dipakai sebagai kunci pencarian: jangan diterjemahkan.
- Bahasa baru: tambah nilai di `AppLang`, folder `assets/data/<kode>/` (daftarkan di `pubspec.yaml`), dan instance `AppStrings` baru.

## Mengubah konten (semua di `assets/data/<bahasa>/`)
| Ingin mengubah | File | Catatan |
|---|---|---|
| Nama, tagline, tentang, kontak, tautan CV, foto | `profile.json` | `contacts[].url` untuk mailto/WhatsApp/LinkedIn/GitHub |
| Pengalaman, pendidikan, bahasa | `experience.json` | urutan array = urutan tampil |
| Skill dan tingkatnya | `skills.json` | tier `core` / `used` / `basic`; `marquee` = pita berjalan |
| Proyek | `projects.json` | lihat di bawah |
| E-book | `ebooks.json` | seri, bagian, sampul, tautan |
| Sertifikat | `certificates.json` | `image` boleh `null` (tampil placeholder), `featured` = tampil di Resume |

Setelah mengubah JSON cukup hot-restart (`R`); tidak perlu generate kode.

### Menambah proyek
Tambahkan objek di `projects.json`:
```json
{
  "id": "nama-unik-url", "tier": "featured|other|personal",
  "name": "Nama Proyek", "client": "Klien", "platform": "Flutter|Flutter Web|Android Native",
  "period": "Jan – Mar 2026", "roleType": "pj|mandiri|anggota", "role": "Peran Anda",
  "summary": "...", "contributions": ["..."], "features": ["..."],
  "flutter": "3.41.6", "state": "Provider dan GetX", "architecture": "Clean Architecture",
  "tags": ["Flutter", "Provider"],
  "images": ["assets/images/projects/nama-unik-url/1.jpg"], "aspect": 0.5,
  "placeholders": 3, "placeholderHints": ["Login", "Beranda", "Detail"],
  "links": [{"label": "Google Play", "type": "playstore", "url": "https://..."}],
  "todo": ["catatan yang belum dikonfirmasi"]
}
```
- `tier`: `featured` tampil di kartu besar (dan teaser beranda), `other` kartu ringkas, `personal` bagian proyek pribadi/ML.
- `aspect` = lebar/tinggi screenshot (mis. 314/630 = 0.5; lanskap > 1).
- Tanpa `images`, otomatis tampil placeholder bernama proyek (`placeholders` = jumlah kotak di halaman detail).
- `type` tautan: `playstore`, `appstore`, `cv`, `web`. `todo` hanya terlihat dengan `SHOW_TODO=true`.

### Mengganti screenshot
1. Simpan JPG di `assets/images/projects/<id>/1.jpg, 2.jpg, ...` (lebar 300-700 px, kualitas ~82, 30-60 KB sudah cukup).
2. Daftarkan di `images` pada `projects.json` dan isi `aspect`.
3. Jika folder `<id>` baru, tambahkan `- assets/images/projects/<id>/` di `pubspec.yaml` (bagian `assets:`), lalu `flutter pub get`.
4. Jangan tampilkan password, token, kredensial, atau data pribadi pada screenshot.

### Menambah e-book / sertifikat
- E-book: tambah bagian pada `series[].parts` (`cover` = `assets/images/ebooks/xxx.jpg`, `url` = tautan Lynk) atau seri baru.
- Sertifikat: tambah item pada `groups[].items`; taruh gambar di `assets/images/certificates/` (sudah otomatis terdaftar).

## Desain dan animasi (ringkas)
Tema gelap ink-navy dengan aksen oranye (kelanjutan portofolio lama) dan sky-blue; showcase ponsel di hero; semua gerak menghormati *reduce motion* (OS/browser) dan konten tetap terbaca bila animasi mati.
- Intro: monogram digambar + fade; hero: text reveal, typing role, ponsel mengambang/tilt mengikuti pointer, crossfade screenshot.
- Navigasi: indikator aktif meluncur, progress scroll, menu mobile layar penuh bertahap, tombol ke atas.
- Scroll reveal bertahap (`Reveal`), counter, garis timeline tergambar, kartu hover (angkat + zoom gambar), Hero cover → halaman detail, galeri + Lightbox (zoom, panah, Esc), kipas sampul e-book.
- Performa: daftar proyek memakai sliver lazy, gambar didecode dengan `cacheWidth`, latar tanpa blur, blur hanya pada bar navigasi.

## Build
```bash
flutter build web --release                       # hosting di root domain
flutter build web --release --base-href "/NAMA_REPO/"   # GitHub Pages repo proyek
```
Hasil di `build/web` (CanvasKit ikut terbawa, ±30 MB di disk; yang diunduh pengunjung jauh lebih kecil karena kompresi dan caching).

## Deployment gratis (belum ada yang dipublikasikan)
| | GitHub Pages | Cloudflare Pages | Firebase Hosting |
|---|---|---|---|
| Biaya | gratis | gratis | gratis (Spark) |
| HTTPS / custom domain | ya / ya | ya / ya | ya / ya |
| Batas | situs ≤1 GB, ±100 GB/bulan | bandwidth tak terbatas, 500 build/bulan | 10 GB simpan, ±360 MB/hari |
| Update | push ke `main` (workflow siap) | push ke Git, otomatis | `firebase deploy` manual/CI |
| Catatan | repo proyek butuh `--base-href` | CDN tercepat, `web/_headers` siap | butuh akun Google + CLI |

**Rekomendasi:** karena Anda sudah memakai GitHub, mulai dengan **GitHub Pages** (workflow `.github/workflows/deploy.yml` sudah disiapkan). Bila nanti butuh performa/bandwidth terbaik atau custom domain yang mudah, pindah ke **Cloudflare Pages** (build command `flutter build web --release`, output `build/web`; perlu Flutter terpasang di build image atau build via GitHub Actions lalu unggah). Karena memakai URL hash, tidak diperlukan konfigurasi rewrite di ketiganya.

Langkah GitHub Pages (setelah Anda setuju): buat repo, `git init`, push ke `main`, aktifkan Settings > Pages > Source: GitHub Actions. Alamat: `https://<user>.github.io/<repo>/`.

## Catatan konten yang perlu Anda lengkapi
Semua item belum terkonfirmasi ada di field `todo` (lihat dengan `--dart-define=SHOW_TODO=true`). Utamanya: screenshot DWP Berdaya, Dishub Parkir 2026, E-Nusantara, Surabaya Tax; nama RINDU/Inkos; Dishub Parkir Retribusi; tautan e-book Flutter Clean Architecture bagian 1 dan 2 (sama); gambar sertifikat Flutter & Dart, Bloc, dan Dagger/Hilt.
