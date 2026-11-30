{
  description = "Contoh project Rust sederhana dengan Nix";

  # Asal package. Revisinya dikunci di flake.lock.
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }:
    let
      # Platform yang didukung project ini.
      systems = [ "aarch64-darwin" "x86_64-linux" "aarch64-linux" ];

      # Membuat output yang sama untuk setiap platform di atas.
      forAllSystems = f:
        nixpkgs.lib.genAttrs systems (system: f nixpkgs.legacyPackages.${system});
    in {
      # Dipakai oleh: nix develop
      devShells = forAllSystems (pkgs: {
        default = pkgs.mkShell {
          packages = [ pkgs.cargo pkgs.rustc pkgs.rustfmt pkgs.clippy ];
        };
      });

      # Dipakai oleh: nix build dan nix run
      packages = forAllSystems (pkgs: {
        default = pkgs.rustPlatform.buildRustPackage {
          pname = "nix-rust-demo";
          version = "0.1.0";
          src = self;
          cargoLock.lockFile = ./Cargo.lock;
          meta.mainProgram = "nix-rust-demo";
        };
      });
    };
}
