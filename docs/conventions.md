# Conventions
Gunakan `fvm` untuk semua perintah Flutter/Dart.
Jika ada feature referensi di AGENTS.md, pola di sana menang atas dokumen ini.

## Hasil & error
- Tipe hasil repository/use case: ikuti `core/usecase/` dan `core/error/` yang sudah ada. Jangan menambah package Either jika belum ada di pubspec.
- Alur: data source membiarkan/melempar `ApiException` -> repository impl memetakan ke `Failure` (asumsi dari struktur core; verifikasi di feature referensi) -> use case meneruskan -> Bloc emit state -> UI tampilkan pesan.
- Mapping error jangan diduplikasi per feature; pakai yang ada di `core/network` dan `core/error`.

## Bloc
- flutter_bloc. Constructor injection use case; `on<Event>(_onEvent)`; handler `async`; emit lewat `Emitter<State>`.
- Event: `<Feature><Aksi>` (mis. `LoginSubmitted`), satu event per aksi user.
- Bloc tidak mengakses repository/data source. Observer global di `core/observers`.

## State
- Immutable (Freezed). Single state + status per proses untuk form, list, pagination, upload, multi API.
- Sealed/union state hanya untuk halaman sederhana satu proses.
- Pagination: `items`, `page`, `hasReachedMax`, `status`.

## Page & widget
- `BlocProvider` + `BlocBuilder`/`BlocListener`/`BlocConsumer`, tanpa business logic.
- Widget menerima data lewat constructor, tidak akses API. Jangan buat widget untuk komponen sepele.
- Gunakan token di `core/theme` (colors, typography, spacing), jangan hardcode.

## DI (GetIt, `core/di`)
- Registrasi dependency baru di `core/di`, ikuti pola registrasi yang sudah ada (cek file di folder itu).
- Constructor injection; jangan memanggil `GetIt` langsung di dalam class domain/data.

## Storage
- Token & data sensitif: `flutter_secure_storage`. Preferensi biasa: `shared_preferences`.
- Key di `core/constants`.

## Environment
`--dart-define=ENV=dev|staging|prod`, dibaca lewat `core/config`.

## Codegen
- Freezed + json_serializable. Setelah ubah model/state: `fvm dart run build_runner build --delete-conflicting-outputs`. Jangan edit `*.g.dart`/`*.freezed.dart`.