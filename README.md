# nix-rust-demo

Contoh project Rust sederhana yang environment dan build-nya diatur pakai Nix.
Yang perlu di-install cuma Nix dengan flakes aktif dan Git. Rust disiapkan oleh Nix.

## Mode development

```bash
nix develop
```

Di dalam dev shell:

```bash
which cargo          # path-nya ada di /nix/store
cargo run -- Budi    # jalankan program
cargo test           # jalankan tes
cargo fmt            # rapikan kode
cargo clippy         # cek kode
```

Ketik `exit` untuk keluar.

## Build dan jalankan lewat Nix

```bash
nix run . -- Budi
```

```bash
nix build
./result/bin/nix-rust-demo Budi
```

`nix build` juga menjalankan `cargo test`. Kalau tesnya gagal, build ikut gagal.

## Isi project

| File | Fungsi |
| --- | --- |
| `src/main.rs` | Kode Rust dan tesnya |
| `Cargo.toml` | Info project dan daftar dependency Rust |
| `Cargo.lock` | Mengunci versi dependency Rust |
| `flake.nix` | Resep dev shell dan build |
| `flake.lock` | Mengunci revisi nixpkgs, termasuk versi Rust yang dipakai |

## Catatan

- Di repo Git, flake cuma membaca file yang sudah di-track. Setelah membuat file baru,
  jalankan `git add <file>` sebelum memakai Nix.
- Platform yang didukung: Mac Apple Silicon dan Linux (x86_64 atau ARM64).
- Untuk update nixpkgs, jalankan `nix flake update`, lalu tes lagi.
