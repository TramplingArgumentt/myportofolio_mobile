Nama : Evan Andrian

NPM : 2506539082

Kelas : PBP B

[![CI](https://github.com/TramplingArgumentt/myportofolio_mobile/actions/workflows/main.yaml/badge.svg?branch=main)](https://github.com/TramplingArgumentt/myportofolio_mobile/actions/workflows/main.yaml)

# MyPortfolio Mobile

## Deskripsi
MyPortfolio Mobile merupakan aplikasi mobile berbasis Flutter yang dibuat sebagai kelanjutan dari website portofolio pribadi saya. Aplikasi ini menampilkan identitas pemilik portofolio dan menu aksi untuk mengelola proyek dan pengalaman. Proyek ini dikembangkan secara bertahap mengikuti instruksi yang diberikan pada setiap penugasan.

Pada implementasi awal, aplikasi dibuat menggunakan Flutter dengan satu halaman utama yang berisi kartu informasi profil dan kartu menu aksi berwarna. Tampilan halaman dapat di-scroll sehingga tetap dapat digunakan pada layar yang tinggi atau lebarnya berbeda-beda, termasuk pada preview Chrome.

## Fitur
- Kartu informasi profil (NPM, Name, Class)
- Menu aksi portofolio: Lihat Proyek, Tambah Proyek, Lihat Pengalaman, Tambah Pengalaman, serta Masuk/Keluar sesuai status autentikasi
- Menampilkan daftar dan detail proyek dari Django REST Framework, termasuk gambar proyek dan Tags
- Memuat pilihan Tags dari database dalam bentuk checkbox multi-pilih
- Menambahkan proyek ke backend dengan autentikasi token dan validasi URL
- Menampilkan daftar dan detail pengalaman secara publik serta menambahkan pengalaman dengan autentikasi token
- Warna berbeda untuk setiap tombol menu
- SnackBar saat tombol ditekan

## Language
- Dart
- Flutter

## Struktur Proyek
```
myportofolio_mobile/
├── lib/
│   ├── main.dart
│   ├── config.dart
│   ├── models/
│   │   ├── experience.dart
│   │   ├── project.dart
│   │   └── project_tag.dart
│   ├── services/
│   │   ├── api_client.dart
│   │   └── auth_state.dart
│   ├── screens/
│   │   ├── experience_detail_screen.dart
│   │   ├── experience_list_screen.dart
│   │   ├── login_screen.dart
│   │   ├── project_detail_screen.dart
│   │   ├── project_list_screen.dart
│   │   ├── experience_form.dart
│   │   ├── menu.dart
│   │   └── project_form.dart
│   └── widgets/
│       ├── auth_guard.dart
│       ├── item_card.dart
│       └── left_drawer.dart
├── test/
│   ├── api_client_test.dart
│   ├── project_form_test.dart
│   ├── project_list_screen_test.dart
│   ├── project_model_test.dart
│   └── widget_test.dart
├── .github/
│   └── workflows/
│       └── main.yaml
├── pubspec.yaml    # Konfigurasi dan dependensi proyek
└── README.md       # Dokumentasi proyek
```

## Cara Menjalankan
Prasyarat: [Flutter SDK](https://docs.flutter.dev/get-started/install) sudah terpasang dan `flutter doctor` tidak menunjukkan masalah berarti.

1. Clone repositori
   ```bash
   git clone https://github.com/TramplingArgumentt/myportofolio_mobile.git
   cd myportofolio_mobile
   ```
2. Unduh dependensi
   ```bash
   flutter pub get
   ```
3. Generate serializer JSON
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
   Berkas `*.g.dart` dihasilkan secara lokal dan sengaja tidak disimpan di Git.
4. Jalankan aplikasi
   ```bash
   # di browser Chrome
   flutter run -d chrome

   # atau di emulator/perangkat yang terhubung
   flutter run
   ```
5. Analisis kode (target: `No issues found!`)
   ```bash
   flutter analyze
   ```

## Integrasi Backend
Kode backend Django tersedia di [repositori myportofolio](https://github.com/TramplingArgumentt/myportofolio). Belum ada URL deployment backend yang dikonfigurasi untuk proyek ini; jalankan backend secara lokal untuk pengujian end-to-end.

Jalankan backend Django dari repositori tersebut setelah dependensinya dipasang:

```bash
python manage.py migrate
python manage.py createsuperuser
python manage.py runserver
```

Kemudian, jalankan aplikasi dari repositori mobile. Konfigurasi bawaan `API_BASE_URL` adalah `http://10.0.2.2:8000` untuk Android emulator. Untuk Flutter Web di Chrome, gunakan:

```bash
flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
```

Untuk perangkat fisik atau build rilis, ganti `API_BASE_URL` dengan alamat backend yang dapat dijangkau perangkat, idealnya menggunakan HTTPS. Jangan menyimpan username, password, atau token API di README maupun source control.

Endpoint yang digunakan aplikasi:
- `GET /api/v1/projects/` untuk daftar proyek publik.
- `GET /api/v1/experience/` untuk daftar pengalaman publik; ketuk item untuk melihat seluruh detail.
- `POST /api/v1/experience/` untuk menambahkan pengalaman dengan header `Authorization: Token <key>`; operasi ini memerlukan pengguna yang berhak sesuai izin backend.
- `GET /api/v1/tags/` untuk pilihan Tags publik (`id` dan `name`).
- `POST /api/v1/auth/token/` untuk memperoleh token login.
- `POST /api/v1/projects/` untuk menambahkan proyek dengan header `Authorization: Token <key>`; operasi ini memerlukan pengguna superuser sesuai izin backend.
- `POST /api/v1/auth/logout/` untuk mencabut token.

## Setup
### Week 7 - 16 November 2026 (Tugas 7)
- Melanjutkan proyek Flutter dari Tutorial 08 dan memisahkan `MyHomePage` ke `menu.dart`
- Mengubah `MyHomePage` menjadi `StatelessWidget`
- Menambahkan 3 `InfoCard` yang berisi NPM, Name, dan Class
- Menambahkan 5 `ItemCard` dengan ikon dan warna berbeda melalui model `ItemHomepage`
- Menambahkan `SnackBar` yang menampilkan pesan sesuai tombol yang ditekan
- Memperbaiki *bottom overflowed* dengan `SingleChildScrollView` dan pengaturan scroll pada `GridView`

### Week 8 - 23 November 2026 (Tugas 8)
- Menambahkan formulir Pengalaman dan menyempurnakan formulir Proyek dengan validasi serta dialog ringkasan.
- Formulir Proyek memuat nama, deskripsi, Tags berupa teks dipisahkan koma, URL proyek, dan URL gambar.
- Menambahkan navigasi formulir dari kartu aksi dan drawer.
- Membuat formulir dapat digulir pada ruang layar terbatas; tanggal mulai Pengalaman menggunakan tanggal hari ini jika tidak diisi.
- Menjalankan `flutter analyze` dan `flutter test`. Pada akhir Week 8, tes widget bawaan masih menguji counter dan belum sesuai dengan aplikasi; tes tersebut diperbarui pada Week 9.

### Week 9 - 30 November 2026 (Tugas 9)
- Mengintegrasikan Project dan Experience dengan Django REST Framework melalui `ApiClient`, `provider`, serta model `@JsonSerializable(fieldRename: FieldRename.snake)`. Field yang ditetapkan backend dan field hasil perhitungan hanya dibaca; kode serializer `*.g.dart` dihasilkan dengan `build_runner` dan diabaikan Git.
- Mengambil daftar Project, Tags, dan Experience secara publik. Experience memiliki layar daftar dengan loading, error/retry, empty state, tarik-untuk-muat-ulang, serta layar detail yang menampilkan field serializer Experience.
- Mengirim Project dan Experience melalui `POST` dengan header `Authorization: Token <key>`. Form Experience menggunakan kode kategori yang sesuai dengan pilihan Django, memvalidasi input, meminta login sebelum pengiriman, menampilkan konfirmasi setelah berhasil, dan menyediakan navigasi ke daftar agar data terbaru dimuat.
- Menangani `ApiException` saat menyimpan Experience. Untuk respons `401`, sesi lokal dihapus dan login diminta kembali; error lain ditampilkan sebagai pesan kegagalan.
- Mengaktifkan `TokenAuthentication` pada endpoint list/detail Experience di backend, tetap mempertahankan izin baca publik dan pemeriksaan izin tulis. Tes API memastikan pemilik dapat membuat Experience dengan token dan daftar tetap bisa dibaca publik.
- Menambahkan tes Flutter untuk parsing/serialisasi Experience, GET publik, POST terautentikasi, serta navigasi daftar ke detail. `flutter analyze`, `flutter test`, dan tes API Django lulus. Build APK lokal belum dapat diverifikasi karena instalasi Android NDK `28.2.13676358` pada mesin pengembangan tidak lengkap.
- Workflow GitHub Actions menggunakan `very_good_workflows` untuk analisis dan tes, membangun APK release, serta mengunggah artefak bernama `app-release-apk`.

#### CI/CD
Workflow berjalan pada push ke branch `main` dan setiap pull request. Hasil APK dapat diunduh dari bagian **Artifacts** pada ringkasan GitHub Actions. Build workflow menggunakan URL API bawaan emulator; sebelum membagikan APK rilis, pastikan perintah build pada `.github/workflows/main.yaml` memakai URL backend deployment melalui `--dart-define=API_BASE_URL=...`.

### Tugas 7

1. Widget tree adalah struktur pohon yang terbentuk dari widget-widget Flutter yang saling bersarang. Akar pohon adalah widget yang dipanggil oleh `runApp()`, yaitu `MyApp` pada proyek ini, lalu bercabang ke widget di bawahnya hingga widget daun seperti `Text` dan `Icon`.

Hubungan parent-child berarti sebuah widget (parent) membungkus satu atau lebih widget lain (child) melalui properti seperti `child` atau `children`. Parent memberikan constraint (batas ukuran) dan menentukan posisi child, sedangkan child menentukan ukurannya sendiri dalam batas tersebut. Data juga mengalir dari parent ke child, misalnya melalui parameter konstruktor seperti `InfoCard(title: 'NPM', content: npm)` atau melalui `Theme.of(context)` yang diwariskan dari `MaterialApp`.

Pada proyek ini, pohonnya kurang lebih `MyApp` → `MaterialApp` → `MyHomePage` → `Scaffold` → `AppBar` dan `SingleChildScrollView` → `Padding` → `Column` → `Row` berisi 3 `InfoCard`, `Text`, dan `GridView` berisi `ItemCard`. Ketika sebuah widget dibangun ulang, hanya bagian pohon di bawahnya yang ikut dibangun ulang sehingga prosesnya efisien.

2. Widget yang digunakan pada proyek ini beserta fungsinya:
- `MyApp`: widget root aplikasi (`StatelessWidget`) yang mengembalikan `MaterialApp`.
- `MaterialApp`: menyediakan konfigurasi aplikasi bergaya Material seperti tema, judul, dan halaman awal (`home`).
- `MyHomePage`: halaman menu utama (`StatelessWidget`) yang menyusun seluruh tampilan.
- `Scaffold`: kerangka dasar halaman yang menyediakan `AppBar`, `body`, dan tempat tampil `SnackBar`.
- `AppBar`: bar judul di bagian atas halaman.
- `SingleChildScrollView`: membuat isi halaman dapat di-scroll agar tidak overflow pada layar yang pendek.
- `Padding`: memberi jarak di sekeliling child.
- `Column`: menyusun child secara vertikal.
- `Row`: menyusun child secara horizontal, dipakai untuk tiga `InfoCard`.
- `Center`: memusatkan child di dalam ruang yang tersedia.
- `SizedBox`: memberi jarak kosong dengan ukuran tetap antar-widget.
- `Text`: menampilkan teks.
- `GridView.count`: menyusun `ItemCard` dalam kisi dengan jumlah kolom tetap, yaitu 3 kolom.
- `InfoCard`: widget buatan sendiri untuk menampilkan judul dan isi informasi profil.
- `Card`: kartu bergaya Material dengan sudut membulat dan bayangan.
- `Container`: wadah serbaguna untuk mengatur ukuran dan padding.
- `ItemCard`: widget buatan sendiri untuk tombol menu berwarna dengan ikon dan teks.
- `Material`: menyediakan permukaan Material dengan warna latar dan sudut membulat, serta tempat efek ripple.
- `InkWell`: mendeteksi sentuhan (`onTap`) dan menampilkan efek ripple.
- `Icon`: menampilkan ikon dari `Icons`.
- `SnackBar`: pesan singkat di bagian bawah layar saat tombol ditekan.
- `ScaffoldMessenger`: mengelola dan menampilkan `SnackBar` pada `Scaffold` yang aktif.
- `Theme`: mengakses data tema, misalnya `colorScheme.primary` untuk warna `AppBar`.
- `MediaQuery`: membaca informasi layar, yaitu lebar layar untuk menentukan lebar `InfoCard`.

3. `MaterialApp` adalah widget tingkat tinggi yang membungkus kebutuhan dasar aplikasi bergaya Material Design, yaitu tema (`ThemeData`), judul aplikasi, halaman awal (`home`), sistem navigasi (`Navigator` dan `routes`), lokalisasi, dan arah teks. Widget ini juga menyiapkan `ScaffoldMessenger` dan `Overlay` yang dibutuhkan oleh `Scaffold`, `SnackBar`, dan dialog.

Karena seluruh widget turunan mengakses tema, navigasi, dan layanan tersebut melalui `BuildContext`, `MaterialApp` diletakkan di posisi paling atas agar seluruh halaman di bawahnya otomatis mewarisi konfigurasi yang sama. Tanpa `MaterialApp`, widget seperti `Scaffold` dan `AppBar` tidak mendapat tema maupun `Navigator` sehingga harus dikonfigurasi secara manual.

4. `StatelessWidget` tidak menyimpan state yang berubah. Tampilannya sepenuhnya ditentukan oleh konfigurasi dari konstruktor yang bersifat `final`. Jika tampilan ingin berubah, parent harus membuat ulang widget dengan data baru. `StatefulWidget` memiliki objek `State` terpisah yang bertahan selama widget hidup dan dapat berubah. Pemanggilan `setState()` memberi tahu Flutter untuk menjalankan `build()` ulang sehingga tampilan diperbarui.

`StatelessWidget` sebaiknya dipilih untuk tampilan statis atau yang hanya bergantung pada data dari parent, seperti `InfoCard`, `ItemCard`, dan `MyHomePage` pada proyek ini. `StatefulWidget` digunakan ketika tampilan harus berubah akibat interaksi atau data internal, misalnya counter, input form, checkbox, animasi, atau data yang dimuat secara asinkron.

5. `BuildContext` adalah penanda lokasi sebuah widget di dalam widget tree. Melalui `context`, widget dapat melihat ke atas pohon untuk menemukan widget leluhur dan data yang diwariskan, sehingga informasi dari leluhur dapat diakses tanpa perlu diteruskan secara manual.

Pada metode `build(BuildContext context)` di proyek ini, `Theme.of(context).colorScheme.primary` mengambil warna utama dari tema `MaterialApp`, `MediaQuery.of(context).size.width` mengambil lebar layar, dan `ScaffoldMessenger.of(context).showSnackBar(...)` mencari `ScaffoldMessenger` terdekat di atas pohon untuk menampilkan `SnackBar`. Karena `context` bergantung pada posisi widget, `context` dari widget yang berada di atas `Scaffold` tidak dapat menemukan `Scaffold` tersebut. Itulah sebabnya `ItemCard` memakai `context` miliknya sendiri yang berada di bawah `Scaffold`.

6. Hot reload menyuntikkan kode Dart yang baru diubah ke Dart VM yang sedang berjalan, lalu membangun ulang widget tree. State aplikasi dipertahankan sehingga prosesnya sangat cepat dan cocok untuk menyesuaikan tampilan seperti warna, teks, dan layout. Hot restart memuat ulang seluruh kode dan menjalankan `main()` dari awal sehingga semua state di-reset ke nilai awal. Prosesnya lebih lambat dibanding hot reload tetapi lebih cepat dibanding full restart, yaitu menghentikan aplikasi lalu menjalankan `flutter run` kembali.

Hot reload saja tidak cukup pada beberapa kasus. Hot restart diperlukan ketika mengubah isi `main()`, nilai variabel global atau static field beserta inisialisasinya, `initState()`, tipe enum atau generic type, atau mengubah widget dari `StatelessWidget` menjadi `StatefulWidget` dan sebaliknya. Full restart diperlukan ketika menambah atau mengubah dependensi di `pubspec.yaml`, menambah aset atau font baru, serta mengubah kode native atau konfigurasi platform seperti `AndroidManifest.xml` dan `Info.plist`.

### Tugas 8

1. `Navigator.push()` menambahkan route baru ke atas navigation stack tanpa menghapus halaman sebelumnya. Kartu **Tambah Proyek** dan **Tambah Pengalaman** menggunakannya untuk membuka formulir, sehingga tombol kembali menutup formulir dan menampilkan halaman sebelumnya. `Navigator.pushReplacement()` mengganti route yang sedang aktif; opsi **Home** di drawer memakainya agar halaman utama tampil menggantikan formulir. `Navigator.pop()` menghapus route teratas, misalnya menutup dialog ringkasan dan kembali ke formulir.

2. `Scaffold` menjadi kerangka halaman dan menampung bagian seperti `AppBar`, `Drawer`, serta isi halaman. Dengan pola yang sama pada halaman utama dan formulir, judul dan navigasi tetap berada di tempat yang konsisten. Warna indigo dipakai pada AppBar formulir dan header drawer; AppBar halaman utama menggunakan `colorScheme.primary` dari tema yang dibuat dengan seed indigo.

3. Formulir menempatkan input secara vertikal di dalam `Column`, dengan `Padding` di sekeliling tiap input dan tombol agar tidak berhimpitan. `SingleChildScrollView` membungkus isi formulir sehingga bagian bawah, termasuk tombol **Simpan**, tetap dapat dijangkau dengan menggulir saat tinggi layar berkurang atau keyboard terbuka.

4. `GlobalKey<FormState>` menghubungkan tombol **Simpan** dengan state dari `Form`, sehingga handler dapat memanggil `validate()` dan `save()`. `validate()` menjalankan setiap `validator`; jika ada yang mengembalikan pesan, pesan itu muncul di kolom terkait dan proses penyimpanan berhenti. Contohnya, nama yang kosong atau hanya berisi spasi ditolak. Jika semua valid, `save()` menjalankan callback `onSaved` untuk mengambil nilai sebelum dialog ringkasan ditampilkan. `keyboardType: TextInputType.url` hanya menyajikan papan ketik yang sesuai; pengguna masih dapat memasukkan URL yang salah, jadi pemeriksaan format tetap diperlukan.

### Tugas 9

1. `@JsonSerializable(fieldRename: FieldRename.snake)` menjaga konversi model Experience ke format JSON DRF, misalnya `startedAt` menjadi `started_at`. Logika konversi berada di model, sehingga widget cukup menggunakan `toJson()` dan tidak perlu menyusun `Map<String, dynamic>` sendiri.

`@JsonKey(includeToJson: false)` mengecualikan ID yang dibuat server dan field hasil perhitungan seperti `is_ongoing` dari request POST. Ini mencegah UUID yang tidak semestinya atau field respons-only ikut dikirim; `fieldRename` juga mencegah kesalahan nama key seperti mengirim `startedAt` ketika backend mengharapkan `started_at`.

2. Future daftar Experience dibuat sekali di `initState()` lalu dipakai oleh `FutureBuilder`. Karena `build()` dapat dipanggil berulang kali saat state berubah, membuat Future di sana bisa mengirim request API berulang dan memicu loading kembali. Saat refresh, aplikasi mengganti Future secara eksplisit agar data diambil ulang.

`ApiException` mempertahankan status HTTP dan pesan respons untuk setiap status non-2xx. Dengan begitu, UI dapat membedakan `401` yang memerlukan login ulang dari daftar kosong yang merupakan hasil valid, lalu menampilkan pesan atau tindakan yang sesuai daripada memakai `null` yang ambigu.

3. `SessionAuthentication` mengidentifikasi pengguna melalui session Django dan cookie browser; request yang mengubah data juga perlu perlindungan CSRF. `TokenAuthentication` memvalidasi token yang dikirim secara eksplisit melalui header `Authorization: Token <key>`, sehingga lebih sesuai untuk aplikasi Flutter mobile yang tidak mengandalkan cookie/session browser.

Backend mempertahankan `SessionAuthentication` untuk Django Admin dan klien web, serta mengaktifkan token untuk request mobile. Pada Experience, pembacaan daftar tetap publik, sementara operasi tulis tetap dibatasi oleh permission backend.

4. Job `build` memakai reusable workflow `very_good_workflows` untuk menyiapkan Flutter dan dependency, lalu menjalankan pemeriksaan format, `flutter analyze`, tes otomatis, dan pelaporan coverage. Konfigurasi proyek menjalankan `build_runner` melalui input `setup`, mengecualikan `*.g.dart` dari coverage, dan menetapkan batas coverage minimum 0%.

Job `build_apk` menyiapkan Flutter, mengambil dependency, menjalankan code generation, membangun APK release, lalu mengunggahnya sebagai artefak `app-release-apk`. Berkas `*.g.dart` diabaikan Git karena dapat direproduksi dari model; CI membuatnya kembali sebelum analisis dan build sehingga kode hasil generasi tetap tersedia tanpa menambah duplikasi atau konflik di repository.

## AI Disclosure:
### Tools
Claude dan Copilot (untuk Tugas 9, AI assistant menggunakan Copilot SDK di VS Code).

### Penggunaan AI
AI saya gunakan sepanjang pengerjaan untuk membantu menganalisis masalah *bottom overflowed by 147 pixels* di preview Chrome, menjelaskan `showDatePicker()` dan validasi form, menyusun draf jawaban reflektif dan README, serta meninjau navigasi dan autentikasi. Pada Tutorial 10, Copilot membantu memeriksa integrasi API Project dan Tags beserta alur daftar/detail. Pada Tugas 9, Copilot membantu mencocokkan model, serializer, permission, dan URL Experience di backend, lalu mengikuti pola Project untuk model JSON, `ApiClient`, layar daftar/detail, form terautentikasi, navigasi, dan tes. Logika dan struktur dasar aplikasi dari Tutorial 08 tetap saya kembangkan sendiri.

### Strategi Prompting
Untuk masalah UI, saya menyertakan petunjuk tugas, isi `main.dart` dan `menu.dart`, serta pesan overflow yang muncul di Chrome. Untuk Tugas 9, saya menyertakan checklist integrasi Experience dan konteks implementasi Project, lalu membatasi perubahan pada integrasi Experience. Saya meminta field request/response dan kode kategori dicocokkan dengan model serta serializer DRF, bukan diasumsikan dari nama field saja.

### Keterbatasan AI
Pada percobaan awal, AI menebak isi `menu.dart` sebelum kode sebenarnya diberikan dan menawarkan perubahan UI yang lebih luas dari masalah overflow. Saran tersebut perlu dibatasi dan diperiksa terhadap source. Pada Tugas 9, pemeriksaan backend menemukan endpoint Experience hanya memakai session authentication sehingga token Flutter tidak dapat dipakai untuk POST; konfigurasi ini perlu diperbaiki dan diuji, bukan hanya menyalin pola Project di sisi Flutter. AI juga tidak dapat memastikan status endpoint deployment atau hasil GitHub Actions tanpa akses ke layanan tersebut.

### Perbaikan Manual
Untuk overflow, saya membatasi perubahan akhir pada `SingleChildScrollView` dan pengaturan scroll `GridView`. Untuk Experience, saya memeriksa field dan nilai kategori terhadap serializer DRF, menambahkan `TokenAuthentication` pada endpoint backend dan tes regresi, lalu menjalankan `flutter analyze`, seluruh tes Flutter, dan tes API Django. Saya juga mencocokkan jawaban reflektif dan dokumentasi dengan perilaku kode yang diterapkan.

### AI Chat Logs
https://claude.ai/share/d4ac2346-e55e-472a-b056-ffb717e63847
https://chatgpt.com/share/6b043677-eb58-83ec-a1a8-56f574bb4c7f
https://chatgpt.com/share/6b06b17e-1c54-83ec-ad83-f3cf97a802ef