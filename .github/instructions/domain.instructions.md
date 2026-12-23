---
applyTo: "lib/features/**/domain/**"
---
# Domain layer
- `entities`: immutable, tanpa JSON/Flutter.
- `repositories`: abstract contract saja.
- `usecases`: satu use case = satu operasi bisnis, extend base di `core/usecase`; hanya memanggil kontrak repository.
- Domain tidak import data atau presentation. Logika UI murni tidak perlu use case.
- Tipe hasil: ikuti `core/usecase/` & `core/error/`; jangan menambah package Either.
Detail: docs/architecture.md, docs/conventions.md.