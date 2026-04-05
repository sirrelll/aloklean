# 🧹 Aloklean - Flutter App

Aplikasi layanan jasa cleaning service yang menghubungkan pelanggan dengan mitra cleaner di wilayah **Samarinda, Kalimantan Timur**.

---

## 📱 Fitur Utama

- ✅ **Splash Screen & Onboarding** yang menarik
- ✅ **Home Screen** dengan kategori layanan, banner promo, dan daftar cleaner
- ✅ **Google Maps** terintegrasi (wilayah Samarinda)
- ✅ **Pencarian & Filter** cleaner berdasarkan layanan dan ketersediaan
- ✅ **Profil Cleaner** dengan rating dan ulasan
- ✅ **Pemesanan** dengan pilihan jadwal, durasi, dan kalkulasi harga otomatis
- ✅ **Tracking Pesanan** real-time di peta
- ✅ **Rating & Review** setelah layanan selesai
- ✅ **Riwayat Pesanan**
- ✅ **Profil Pengguna**

---

## 🛠️ Setup & Instalasi

### 1. Clone / Download Project
```bash
cd aloklean
flutter pub get
```

### 2. Setup Google Maps API Key

Dapatkan API Key dari [Google Cloud Console](https://console.cloud.google.com/):
- Aktifkan: **Maps SDK for Android**, **Maps SDK for iOS**, **Geocoding API**

#### Android
Edit file `android/app/src/main/AndroidManifest.xml`:
```xml
<meta-data android:name="com.google.android.geo.API_KEY"
           android:value="MASUKKAN_API_KEY_ANDA_DISINI"/>
```

#### iOS
Edit file `ios/Runner/AppDelegate.swift`:
```swift
import GoogleMaps

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(...) -> Bool {
    GMSServices.provideAPIKey("MASUKKAN_API_KEY_ANDA_DISINI")
    ...
  }
}
```

Juga edit `ios/Runner/Info.plist` tambahkan:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Aloklean membutuhkan lokasi untuk menemukan cleaner terdekat</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>Aloklean membutuhkan lokasi untuk tracking pesanan</string>
```

### 3. Jalankan Aplikasi
```bash
flutter run
```

---

## 📁 Struktur Project

```
lib/
├── main.dart                    # Entry point
├── constants/
│   └── app_constants.dart       # Colors, themes, styles
├── models/
│   └── models.dart              # Data models & dummy data
├── widgets/
│   └── widgets.dart             # Reusable widgets
└── screens/
    ├── splash_onboarding.dart   # Splash & onboarding
    ├── main_screen.dart         # Bottom navigation
    ├── home_screen.dart         # Beranda
    ├── map_screen.dart          # Peta Google Maps
    ├── cleaner_detail_screen.dart # Detail cleaner
    ├── booking_screen.dart      # Pemesanan
    ├── order_tracking_screen.dart # Tracking pesanan
    └── other_screens.dart       # Rating, History, Profile
```

---

## 🎨 Desain

| Warna | Hex | Penggunaan |
|-------|-----|------------|
| Primary | `#2EC4B6` | Warna utama (teal) |
| Accent | `#FF6B35` | Aksen (orange) |
| Background | `#F8FFFE` | Latar belakang |
| Text Primary | `#1A2E35` | Teks utama |

---

## 🗺️ Google Maps - Samarinda

Koordinat pusat kota Samarinda yang digunakan:
- **Latitude**: -0.5022
- **Longitude**: 117.1536
- **Zoom Level**: 13.5

---

## 📋 Dependencies

```yaml
google_maps_flutter: ^2.5.3    # Peta Google Maps
geolocator: ^10.1.0            # GPS & Lokasi
intl: ^0.18.1                  # Format tanggal Indonesia
provider: ^6.1.1               # State management
flutter_rating_bar: ^4.0.1    # Komponen rating bintang
cached_network_image: ^3.3.0  # Cache gambar
smooth_page_indicator: ^1.1.0 # Indikator halaman
```

---

## 🚀 Pengembangan Selanjutnya

- [ ] Integrasi backend API (Node.js / Firebase)
- [ ] Sistem autentikasi (OTP SMS)
- [ ] Payment gateway (Midtrans / DOKU)
- [ ] Push notification real-time
- [ ] Chat in-app antara pelanggan dan cleaner
- [ ] Dashboard mitra cleaner (app terpisah atau mode)
- [ ] Integrasi dengan Samarinda Open Data untuk area coverage

---

## 👨‍💻 Developer Notes

- Semua data saat ini menggunakan **dummy data** di `models/models.dart`
- Untuk produksi, ganti dengan API calls ke backend
- Google Maps perlu **API Key aktif** untuk berfungsi

---

*Aloklean - Bersih, Cepat, Terpercaya* ✨
