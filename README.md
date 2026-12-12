# Latihan Firebase Mobile — Integrasi REST API & Push Notification (Materi 9)

Aplikasi mobile berbasis **Flutter** (`pertemuan_8`) yang terhubung dengan backend REST API (`notification_api` — **Flask + MySQL**) menggunakan autentikasi **Firebase Authentication** (*Firebase ID Token / Bearer*) serta dukungan *Push Notification* melalui **Firebase Cloud Messaging (FCM)** dan **Flutter Local Notifications**.

| Identitas | Keterangan |
| :--- | :--- |
| **Nama** | Firlo Abdul Fatur |
| **NIM** | 1124160119 |
| **Kelas** | TI 24 SE 1 |
| **Program Studi** | Teknik Informatika |

---

## 🔐 Akun Uji Coba (Test User)

Gunakan akun berikut untuk login dan melakukan pengujian aplikasi:

| Field | Nilai |
| :--- | :--- |
| **Email** | `[EMAIL_ADDRESS]` *(sesuaikan dengan akun tes di Firebase)* |
| **Password** | `11111` *(sesuaikan dengan password akun tes)* |

---

## 📱 Tangkapan Layar (Screenshots)

### 1. Autentikasi, Dashboard, Profil & Kotak Masuk

| Login Aplikasi | Dashboard (Profil Belum Lengkap) | Ubah   Profil (Profil Saya) | Kotak Masuk |
| :---: | :---: | :---: | :---: |
| <img src="screenshots/login_screen.jpeg" width="200" alt="Login Aplikasi"/> | <img src="screenshots/dashboard_firlo.jpeg" width="200" alt="Dashboard"/> | <img src="screenshots/profile_screen.jpeg" width="200" alt="Ubah Profil"/> | <img src="screenshots/inbox_screen.jpeg" width="200" alt="Kotak Masuk"/> |

### 2. Pengujian Multi-Device (Dashboard & FCM Token)

| Device 1 (Ilyas) | Device 2 (Rafli) | Device 3 (Azriel) | Device 4 (Rani) | Device 5 (Anggara) |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/device_1_ilyas.jpeg" width="180" alt="Device 1 Ilyas"/> | <img src="screenshots/device_2_rafli.jpeg" width="180" alt="Device 2 Rafli"/> | <img src="screenshots/device_3_azriel.jpeg" width="180" alt="Device 3 Azriel"/> | <img src="screenshots/device_4_rani.jpeg" width="180" alt="Device 4 Rani"/> | <img src="screenshots/device_5_anggara.jpeg" width="180" alt="Device 5 Anggara"/> |

### 3. Pengujian Push Notification (FCM)

| Notifikasi 1 (Ilyas) | Notifikasi 2 (Rafli) | Notifikasi 3 (Azriel) | Notifikasi 4 (Rani) | Notifikasi 5 (Anggara) |
| :---: | :---: | :---: | :---: | :---: |
| <img src="screenshots/notif_1_ilyas.jpeg" width="180" alt="Notifikasi 1 Ilyas"/> | <img src="screenshots/notif_2_rafli.jpeg" width="180" alt="Notifikasi 2 Rafli  "/> | <img src="screenshots/notif_3_azriel.jpeg" width="180" alt="Notifikasi 3 Azriel"/> | <img src="screenshots/notif_4_rani.jpeg" width="180" alt="Notifikasi 4 Rani"/> | <img src="screenshots/notif_5_anggara.jpeg" width="180" alt="Notifikasi 5 Anggara"/> |

### 4. Web Admin (Notifikasi Kampus)

| Data User (Web Admin) | Device Terdaftar (Web Admin) |
| :---: | :---: |
| <img src="screenshots/data_users.jpeg" width="420" alt="Data User Web Admin"/> | <img src="screenshots/list_devices.jpeg" width="420" alt="Device Terdaftar Web Admin"/> |

### Keterangan Screenshot
- `screenshots/login_screen.jpeg` — Halaman login menggunakan Firebase Authentication (Email & Password).
- `screenshots/dashboard_firlo.jpeg` — Halaman Dashboard (`firloabdh@gmail.com`) dengan banner pengingat *Lengkapi profil Anda*, detail profil, menu Kotak Masuk, dan tombol Ubah Profil.
- `screenshots/profile_screen.jpeg` — Halaman **Profil Saya** untuk melengkapi/mengubah data mahasiswa (Nama lengkap, NIM, Program Studi, Angkatan, dan No. HP).
- `screenshots/inbox_screen.jpeg` — Halaman **Kotak Masuk** dengan filter *Belum dibaca saja* serta daftar notifikasi dari Web Admin.
- `screenshots/device_1_ilyas.jpeg` — Dashboard terisi lengkap pada perangkat **Ilyas**.
- `screenshots/device_2_rafli.jpeg` — Dashboard pada perangkat **Rafli** beserta kartu *Info teknis: FCM Token* yang menampilkan token dan tombol **Salin Token**.
- `screenshots/device_3_azriel.jpeg` — Dashboard terisi lengkap pada perangkat **Azriel** setelah menyimpan profil.
- `screenshots/device_4_rani.jpeg` — Dashboard terisi lengkap pada perangkat **Rani**.
- `screenshots/device_5_anggara.jpeg` — Dashboard terisi lengkap pada perangkat **Anggara**.
- `screenshots/notif_1_ilyas.jpeg` s.d. `screenshots/notif_5_anggara.jpeg` — Bukti penerimaan Push Notification (FCM) pada 5 perangkat uji coba (panel notifikasi & *lock screen*).
- `screenshots/data_users.jpeg` — Halaman **Data User** di Web Admin (Notifikasi Kampus) yang menampilkan daftar user mahasiswa yang tersinkronisasi di database MySQL.
- `screenshots/list_devices.jpeg` — Halaman **Device Terdaftar** di Web Admin yang menampilkan daftar perangkat Android dan FCM Token aktif.

---

## ✨ Fitur Utama

- **Autentikasi & REST API (`ApiService`):**
  - Login menggunakan Firebase Authentication dan otomatis menyinkronkan profil user ke database MySQL (`POST /api/me/login`) dengan header `Authorization: Bearer <Firebase_ID_Token>`.
  - Registrasi FCM token perangkat otomatis saat login (`POST /api/me/devices`), pembaruan otomatis saat `onTokenRefresh`, dan penghapusan token saat logout (`DELETE /api/me/devices/{token}`).
  - Konfigurasi alamat server dinamis lewat `ApiConfig` (`--dart-define=API_BASE_URL=...` atau URL tunnel HTTPS ngrok `https://staleness-unworn-unworldly.ngrok-free.dev/api`).
- **Dashboard & Manajemen Profil (`DashboardScreen` & `ProfileScreen`):**
  - Menampilkan data mahasiswa (Nama, Email, NIM, Program Studi, Angkatan, No. HP, Role), banner pengingat profil belum lengkap, serta badge jumlah notifikasi yang belum dibaca.
  - Pembaruan profil (`PUT /api/me`) dilengkapi validasi lokal pada form serta penanganan validasi server (`422` / `409` untuk NIM duplikat).
- **Kotak Masuk & Detail Notifikasi (`InboxScreen` & `NotificationDetailScreen`):**
  - Daftar riwayat notifikasi (`GET /api/me/notifications`) dengan filter *Belum dibaca saja*, *pull-to-refresh*, dan fitur *Tandai semua dibaca* (`PATCH /api/me/notifications/read-all`).
  - Penandaan status dibaca otomatis (`PATCH /api/me/notifications/{id}/read`) ketika halaman Detail Notifikasi dibuka, baik dari klik pop-up push notification maupun dari Kotak Masuk.
- **Push Notification 3 Kondisi (`NotificationService`):**
  - Mendukung penerimaan notifikasi dan navigasi otomatis ke halaman Detail pada kondisi **Foreground** (`flutter_local_notifications`), **Background** (`onMessageOpenedApp`), maupun **Terminated** (`getInitialMessage`).

---

## 📂 Struktur Proyek

```text
lib/
├── api/
│   ├── api_config.dart                  # Konfigurasi Base URL API & timeout
│   └── api_service.dart                 # Client HTTP, Bearer token & seluruh endpoint API
├── models/
│   ├── user_profile.dart                # Model data profil mahasiswa (fromJson)
│   └── app_notification.dart            # Model data notifikasi & NotificationPage
├── screens/
│   ├── dashboard_screen.dart            # Dashboard profil, badge notifikasi & logout
│   ├── profile_screen.dart              # Form ubah profil mahasiswa
│   └── inbox_screen.dart                # Kotak masuk, filter unread & mark-all-read
├── main.dart                            # Entry point, inisialisasi Firebase & AuthWrapper
├── notification_service.dart            # Konfigurasi FCM (foreground/background/terminated)
├── notification_detail_screen.dart      # Halaman detail notifikasi & auto mark-as-read
└── fcm_token_card.dart                  # Kartu informasi & tombol salin FCM Token
```
