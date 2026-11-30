# Flutter Firebase CRUD

Proyek aplikasi mobile **Flutter** (proyek UTS Pemrograman Mobile 3) untuk mengimplementasikan autentikasi pengguna serta operasi **CRUD (Create, Read, Update, Delete)** data pengguna secara real-time menggunakan **Firebase Authentication** dan **Cloud Firestore**.

## Fitur Utama

- **Autentikasi Login & Registrasi (`logreg.dart`):** halaman masuk dan pendaftaran akun terhubung ke Firebase.
- **Manajemen Data Pengguna (`userdata.dart` & `firebase_service.dart`):** formulir tambah dan ubah data pengguna yang tersimpan di Firebase.
- **Daftar & Item Pengguna (`userlist.dart` & `useritem.dart`):** menampilkan koleksi data pengguna secara dinamis dengan aksi kelola per item.

## Tech Stack

- **Framework:** Flutter (Dart)
- **Backend / Database:** Firebase Authentication & Cloud Firestore (`firebase_service.dart`)

## Struktur Proyek

```text
lib/
├── main.dart               # Entry point & inisialisasi Firebase
├── firebase_options.dart   # Konfigurasi opsi Firebase
├── firebase_service.dart   # Layanan akses & operasi CRUD Firebase
├── logreg.dart             # Halaman Login & Register
├── userdata.dart           # Model & form pengelolaan data pengguna
├── userlist.dart           # Halaman daftar pengguna
└── useritem.dart           # Komponen tampilan item pengguna
```

## Cara Menjalankan

1. Clone repositori dan install dependensi:
   ```bash
   git clone https://github.com/QiuuDev/flutter-firebase-crud.git
   cd flutter-firebase-crud
   flutter pub get
   ```
2. **Konfigurasi Firebase sendiri:** hubungkan ke proyek Firebase milik Anda lewat `flutterfire configure` atau tambahkan `google-services.json` / `GoogleService-Info.plist` (lihat [GITHUB_SETUP.md](GITHUB_SETUP.md)).
3. Jalankan aplikasi:
   ```bash
   flutter run
   ```

---

Proyek oleh [Muhammad Qodri (@QiuuDev)](https://github.com/QiuuDev)
