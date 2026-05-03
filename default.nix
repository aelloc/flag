{ pkgs, ... }:
pkgs.rustPlatform.buildRustPackage {
  pname = "flag";
  version = "0.1";

  nativeBuildInputs = with pkgs; [
    # Hail the Nix
    nixd
    statix
    deadnix
    nixfmt

    # Rust
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer
    cargo-watch
    openssl
  ];

  src = pkgs.lib.cleanSource ./.;
  cargoLock.lockFile = ./Cargo.lock;
}
