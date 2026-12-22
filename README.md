# Homebrew tap for Lazaret

[Lazaret](https://github.com/dusanx/lazaret) is a sandbox for coding agents: a small Linux VM,
with Lazaret controlling what crosses the boundary. This tap installs its macOS release binary
(Apple silicon, macOS 13 or newer).

```
brew install dusanx/lazaret/lazaret
lazaret setup
```

The formula installs the same file as the release download, checked against its sha256. The
license notices of the code built into it go to `$(brew --prefix)/share/doc/lazaret/`.

Licensed under either of [Apache-2.0](LICENSE-APACHE) or [MIT](LICENSE-MIT), at your option.
