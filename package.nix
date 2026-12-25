# SPDX-FileCopyrightText: 2022-2026 The Inuus Developers
#
# SPDX-License-Identifier: GPL-3.0-or-later

{
  lib,
  rustPlatform,
}:
rustPlatform.buildRustPackage {
  pname = "inuus";
  version = (lib.importTOML ./Cargo.toml).package.version;

  src = lib.cleanSource ./.;

  cargoLock = {
    lockFile = ./Cargo.lock;
    # Allow dependencies to be fetched from git and avoid having to set the outputHashes manually
    allowBuiltinFetchGit = true;
  };

  meta = with lib; {
    description = "Dynamic multi-backend OpenSSH agent for secure on-demand key management, written in Rust";
    homepage = "https://github.com/shymega/Inuus";
    license = licenses.gpl3Plus;
    mainProgram = "inud";
  };
}
