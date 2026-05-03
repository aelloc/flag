{ self, pkgs, ... }:
pkgs.mkShell {
  packages = with pkgs; [
    # Rust
    rustc
    cargo
    rustfmt
    clippy
    rust-analyzer
    cargo-watch
    lldb

    # Temp
    python3

    # Nix
    alejandra
    nixd
    deadnix
    statix
    self.formatter.${system}
  ];

  shellHook = ''
    echo Hello

    python check.py
  '';
}
