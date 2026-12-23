---
applyTo: "lib/features/**/data/**"
---
# Data layer
Struktur: `data/{datasources/, models/, repositories/}`.
- `datasources`: remote (Dio client dari `core/network`) dan local (shared_preferences / secure storage). Tanpa business logic. Endpoint dari `core/constants`.
- `models`: Freezed + json_serializable, tidak bocor ke domain.
- `repositories`: implementasi kontrak dari `domain/repositories`; map model -> entity; petakan `ApiException` -> `Failure` sesuai pola di core.
- Data tidak import presentation. Jangan tulis mapping error sendiri.
- Token/sensitif: flutter_secure_storage.
- Codegen: `fvm dart run build_runner build --delete-conflicting-outputs`.
Detail: docs/architecture.md, docs/conventions.md.