# Arsitektur
Standar ini berlaku untuk FEATURE BARU. Feature lama dibiarkan apa adanya.

## Dependency rule
```
Presentation -> Domain <- Data
```
- Domain tidak import Data maupun Presentation; bebas dari Flutter & JSON.
- Presentation hanya memanggil use case (lewat Bloc).
- Data mengimplementasi kontrak repository dari domain, memetakan model -> entity.
- Feature tidak mengimpor data/presentation feature lain. Kebutuhan lintas feature lewat `core/` atau `shared/`.

## Struktur `lib/`
```
lib/
├── app.dart, main.dart
├── core/    config, constants, di, error, extensions, network, observers, router, theme, usecase, utils
├── features/<feature>/
│   ├── data/          datasources/, models/, repositories/ (impl)
│   ├── domain/        entities/, repositories/ (kontrak), usecases/
│   └── presentation/  bloc/, pages/, widgets/
└── shared/widgets/    widget reusable lintas feature
```
Assets (fonts, icons, images): TODO cek lokasi sebenarnya.

## Tanggung jawab
- `datasources/`: remote (Dio) & local (shared_preferences / secure storage). Tanpa business logic. Endpoint dari `core/constants`.
- `models/`: JSON serializable (Freezed + json_serializable), tidak bocor ke domain.
- `repositories/` (data): implementasi kontrak, map model -> entity, tangani error.
- `entities/`: immutable, tanpa JSON/Flutter.
- `repositories/` (domain): abstract contract.
- `usecases/`: satu use case = satu operasi bisnis, extend base di `core/usecase`.
  Logika UI murni (format, validasi form) tidak perlu use case.
- `bloc/`: state & event; `pages/`: layar; `widgets/`: widget khusus feature (lintas feature -> `shared/widgets`).

## Core
- `network/`: Dio client + ApiException. `error/`: Failure. `router/`: GoRouter. `di/`: GetIt.
- `config/`: environment (`--dart-define=ENV=dev|staging|prod`).

## Checklist feature baru
1. `domain/`: entities -> repository contract -> usecases.
2. `data/`: models -> datasources -> repository impl.
3. `presentation/`: bloc (event, state) -> pages -> widgets.
4. Daftarkan dependency di `core/di` dan route di `core/router`.
5. Jalankan codegen: `fvm dart run build_runner build --delete-conflicting-outputs`.
6. Update docs/repo_map.md.