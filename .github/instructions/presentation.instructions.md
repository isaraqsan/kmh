---
applyTo: "lib/features/**/presentation/**"
---
# Presentation layer
Struktur: `presentation/{bloc/, pages/, widgets/}`.
- Bloc: constructor injection use case, `on<Event>(_onEvent)`, handler `async`, emit lewat `Emitter<State>`. Tidak akses repository/data source.
- Event: `<Feature><Aksi>`. State immutable (Freezed): single state + status per proses untuk form/list/pagination/upload; union state hanya untuk halaman sederhana.
- Page: `BlocProvider` + `BlocBuilder`/`BlocListener`/`BlocConsumer`, tanpa business logic.
- Widget feature di `widgets/`; lintas feature di `lib/shared/widgets`. Pakai token `core/theme`, jangan hardcode warna/ukuran.
- Route baru didaftarkan di `core/router`.
Detail: docs/conventions.md.