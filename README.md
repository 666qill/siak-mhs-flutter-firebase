# 🎓 SIAK Mahasiswa — Aplikasi Akademik Mahasiswa dengan Firebase Authentication dan Cloud Firestore

Aplikasi akademik mahasiswa berbasis **Flutter** yang mengimplementasikan **Firebase Authentication** untuk sistem login, serta **Cloud Firestore** untuk menyimpan dan mengelola data riwayat pendidikan mahasiswa secara real-time.

Project ini dibuat sebagai studi kasus pembelajaran integrasi Flutter dengan layanan Firebase (Backend as a Service), cocok untuk siapa saja yang ingin belajar autentikasi pengguna dan operasi CRUD pada aplikasi mobile.

---

## ✨ Fitur

- 🔐 **Login & Autentikasi** — Sistem login menggunakan Email & Password melalui Firebase Authentication
- 📚 **Riwayat Pendidikan (CRUD)** — Tambah, lihat, ubah, dan hapus data riwayat pendidikan mahasiswa menggunakan Cloud Firestore
- ☁️ **Realtime Database** — Data tersinkronisasi secara langsung dengan Cloud Firestore

## 🛠️ Teknologi yang Digunakan

| Teknologi | Fungsi |
|---|---|
| [Flutter](https://flutter.dev/) | Framework UI untuk membangun aplikasi mobile |
| [Firebase Authentication](https://firebase.google.com/docs/auth) | Autentikasi pengguna (Email & Password) |
| [Cloud Firestore](https://firebase.google.com/docs/firestore) | Database NoSQL realtime untuk menyimpan data |
| Dart | Bahasa pemrograman utama |

## 📋 Prasyarat

Sebelum menjalankan project ini, pastikan sudah menginstal:

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (>=2.17.3 <3.0.0)
- Android Studio / VS Code dengan plugin Flutter & Dart
- Akun [Firebase](https://firebase.google.com/) dan project Firebase yang sudah dibuat
- Emulator Android atau perangkat fisik untuk testing

## 🚀 Instalasi & Menjalankan Project

1. **Clone repository ini**
   ```bash
   git clone https://github.com/666qill/siak-mhs-flutter-firebase.git
   cd siak-mhs-flutter-firebase
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Setup Firebase**
   - Buat project baru di [Firebase Console](https://console.firebase.google.com/)
   - Tambahkan aplikasi Android dengan Application ID yang sesuai (lihat `android/app/build.gradle`)
   - Unduh file `google-services.json` dari Firebase Console
   - Letakkan file tersebut di folder `android/app/`
   - Aktifkan **Authentication > Sign-in method > Email/Password**
   - Aktifkan **Cloud Firestore Database** (mode test/production sesuai kebutuhan)

   > ⚠️ **Catatan:** File `google-services.json` **tidak disertakan** dalam repository ini (lihat `.gitignore`) karena berisi konfigurasi unik per project Firebase. Setiap orang yang menjalankan project ini **wajib membuat project Firebase sendiri** dan menambahkan file konfigurasinya secara manual.
   >
   > Perlu diketahui, **Cloud Firestore mewajibkan Firebase project untuk di-upgrade ke paket Blaze (Pay as you go)**, meskipun pemakaian kecil tetap masuk kuota gratis bulanan. Upgrade ini membutuhkan kartu debit/kredit untuk verifikasi.

4. **Jalankan aplikasi**
   ```bash
   flutter run
   ```

   Jika terjadi error saat menjalankan, coba refresh package dengan langkah berikut:
   ```bash
   flutter clean
   rm pubspec.lock
   flutter pub get
   flutter pub upgrade --major-versions
   ```

## 📦 Dependencies Utama

```yaml
dependencies:
  cupertino_icons: ^1.0.2
  firebase_auth: ^4.2.1
  firebase_core: ^2.4.0
  cloud_firestore: ^4.2.0
```

## 📂 Struktur Project (Singkat)

```
lib/
├── main.dart          # Entry point aplikasi
├── pages/
│   ├── splash.dart    # Halaman splash screen
│   ├── login.dart     # Halaman login
│   └── home.dart      # Halaman utama setelah login
└── widgets/
    └── item_card.dart # Komponen card untuk riwayat pendidikan
```

## 🤝 Kontribusi

Kontribusi, isu, dan permintaan fitur sangat diterima! Jangan ragu untuk membuka [issue](../../issues) atau mengirimkan [pull request](../../pulls).

## 📄 Lisensi

Project ini bersifat open source dan tersedia untuk tujuan pembelajaran. Silakan gunakan dan modifikasi sesuai kebutuhan.

---

⭐ Jangan lupa kasih star kalau project ini bermanfaat!
