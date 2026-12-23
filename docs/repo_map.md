# Repo Map
Update setiap menambah/mengubah/menghapus feature. Satu baris per feature.

## Entrypoint
- `lib/main.dart`: entry point (TODO: bootstrap apa saja).
- `lib/app.dart`: root MaterialApp.
- Routing: `lib/core/router/` (GoRouter). DI: `lib/core/di/` (GetIt).

## Features
| Feature | Data | Domain | Presentation | Catatan |
|---|---|---|---|---|
| TODO | datasources, models, repositories | entities, repositories, usecases | bloc, pages, widgets | isi lewat scan satu kali |

## Core & shared
- `lib/core/`: config, constants, di, error, extensions, network, observers, router, theme, usecase, utils.
- `lib/shared/widgets/`: TODO (daftar singkat widget reusable).