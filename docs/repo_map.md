# Repo Map
Update setiap menambah/mengubah/menghapus feature. Satu baris per feature.

## Entrypoint
- `lib/main.dart`: bootstrap Flutter binding, orientasi portrait, `configureDependencies()`, `BlocObserver`, lalu `runApp(const App())`.
- `lib/app.dart`: root `MaterialApp.router` dengan GoRouter dan theme light/dark.
- Routing: `lib/core/router/app_router.dart` (GoRouter).
- DI: `lib/core/di/injection.dart` (`GetIt`; `configureDependencies()`).
- Asset: `lib/shared/widgets/app_image.dart` mendukung asset dan network image.

## Features
| Feature | Data | Domain | Presentation | Catatan |
|---|---|---|---|---|
| splash | - | - | `presentation/pages/splash_page.dart` | `StatefulWidget`, animasi splash, navigasi ke home lewat GoRouter |
| home | - | - | `presentation/pages/home_page.dart` | `StatelessWidget`, halaman UI utama tanpa Bloc/use case |
| auth | `datasources/`, `models/`, `repositories/` | `entities/`, `repositories/`, `usecases/` | `bloc/`, `pages/` | Global AuthBloc, dummy login 800 ms, sesi tersimpan di flutter_secure_storage |
| touring | `datasources/`, `models/`, `repositories/`, `services/`, `utils/` | `entities/`, `repositories/`, `usecases/` | `bloc/`, `pages/` | Tracking live, riwayat, detail rute, statistik, grafik kecepatan, GPX/CSV, export share |

## Core & shared
- `lib/core/`: config, constants, di, error, extensions, network, observers, router, theme, usecase, utils.
- `lib/shared/widgets/`: `app_button.dart`, `app_image.dart`, `app_loading.dart`, `app_state_widgets.dart`, `app_text_field.dart`; diekspor lewat `widgets.dart`.