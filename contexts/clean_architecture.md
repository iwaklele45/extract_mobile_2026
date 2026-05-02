# 1. ROOT PROJECT (Pintu Masuk)

lib
├── main.dart # Jalankan DI & App Runner
├── app.dart # Konfigurasi GoRouter & Tema Global
└── di_container.dart # Tempat GetIt mendaftarkan paket-paket bawah

# 2. CORE UI (Hanya Desain & Komponen Atom)

packages/core_ui/lib
├── src
│ ├── colors.dart # Indigo 950, 600, dsb.
│ ├── theme.dart # Konfigurasi ThemeData
│ └── widgets # Reusable widgets (CustomButton, InputField)
└── core_ui.dart # Export semua file di atas

# 3. CORE SERVICES (Infrastruktur)

packages/core_services/lib
├── src
│ ├── api_client.dart # Wrapper Dio
│ └── local_storage.dart # Konfigurasi SQLite/Hive
└── core_services.dart

# 4. EXTRACT FEATURE (Fitur Utama)

packages/extract/lib
├── src
│ ├── domain # Entity & Abstract Repository
│ ├── data # Model (JSON) & Implementation Repository
│ └── presentation # PINDAHKAN BLOC & PAGES KE SINI
│ ├── bloc # Logika State (OCRBloc, ClaimBloc)
│ ├── pages # DashboardPage, CapturePage
│ └── widgets # Widget khusus fitur (ClaimCard)
└── extract.dart
