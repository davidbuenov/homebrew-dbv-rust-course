# homebrew-dbv-rust-course

Homebrew tap for [DBV Rust desde Cero (Rust from Scratch)](https://github.com/davidbuenov/dbv-rust-course) — an interactive Rust course as a desktop app, with Professor Rust and Baby Rust, real compiler output and an optional AI tutor. Built with Rust + Tauri v2.

This repository only contains the Homebrew Cask. The source code and the macOS `.dmg` live in [davidbuenov/dbv-rust-course](https://github.com/davidbuenov/dbv-rust-course). Website: <https://davidbuenov.github.io/dbv-rust-course/>.

## Install

```sh
brew tap davidbuenov/dbv-rust-course
brew install --cask dbv-rust-course
```

macOS (Intel and Apple Silicon, universal `.dmg`). The app is not signed or notarised by Apple yet; the Cask removes the quarantine flag after installing. If macOS still blocks it, run `xattr -cr "/Applications/DBV Rust desde Cero.app"`.

## Update

```sh
brew upgrade --cask dbv-rust-course
```

The Cask is updated by hand after each Release for now.

## Uninstall

```sh
brew uninstall --cask dbv-rust-course
```

MIT © 2026 David Bueno Vallejo.
