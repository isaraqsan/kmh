# <Nama Project>
Flutter + Dart. Clean Architecture, feature-first: `lib/features/<feature>/{data,domain,presentation}`.
Stack: flutter_bloc, get_it, dio, go_router, shared_preferences, flutter_secure_storage, freezed + json_serializable.

## Commands (WAJIB pakai FVM, jangan `flutter`/`dart` tanpa `fvm`)
- Install: `fvm flutter pub get`
- Codegen: `fvm dart run build_runner build --delete-conflicting-outputs`
- Analyze: `fvm flutter analyze`
- Test: `fvm flutter test`
- Run: `fvm flutter run --dart-define=ENV=dev` (juga `staging`, `prod`)

## Docs (baca hanya jika relevan)
- [Peta feature & file](docs/repo_map.md): MULAI DARI SINI
- [Arsitektur & checklist feature baru](docs/architecture.md)
- [Standar Bloc, state, DI, error handling](docs/conventions.md)

## Feature referensi (tiru polanya)
- TODO: isi satu feature yang jadi contoh, mis. `lib/features/<nama>/`.
Untuk feature baru, tiru HANYA feature referensi. Jangan meniru feature lain meskipun terlihat mirip. Jika belum diisi, ikuti docs/architecture.md.

## Aturan kerja
- Standar docs berlaku untuk FEATURE BARU. Feature lama jangan dirapikan/dimigrasi kecuali diminta.
- Jangan scan seluruh `lib/`. Baca repo_map, lalu buka hanya feature yang relevan.
- Jangan refactor di luar yang diminta. Pertahankan business logic yang sudah jalan.
- Cek `pubspec.yaml` sebelum menambah package. Jangan menambah package Either (dartz/fpdart) kecuali sudah ada.
- Jangan abstraksi berlebihan. Jika pattern existing lebih baik dari docs, jelaskan dulu sebelum mengubah.
- Jangan edit file generated (`*.g.dart`, `*.freezed.dart`).
- Presentation tidak mengakses repository/data source; hanya lewat use case.
- Endpoint & storage key di `core/constants`, jangan hardcode di data source.
- Setelah menambah/mengubah/menghapus file feature, update docs/repo_map.md.
- Jangan membuat file dokumentasi baru kecuali diminta.
- Nama file `snake_case`, class `PascalCase`.