# Homebrew tap

```sh
brew tap gustavofsantos/tap
```

## pln

[pln](https://github.com/gustavofsantos/pln) is a Vim-like terminal viewer for CSV, TSV, and other
delimited files.

```sh
brew install gustavofsantos/tap/pln
pln --version
```

The formula uses prebuilt archives for Intel and ARM64 on macOS and Linux.
Homebrew checks the archive's SHA-256 digest before installing it.

See the [pln release guide](https://github.com/gustavofsantos/pln/blob/main/RELEASING.md)
for instructions on updating the formula.

## Morgan

[Morgan](https://github.com/gustavofsantos/morgan) is boards of notes for you and your AI agents.
Morgan.app is not signed, so the formula builds it on your Mac (Rust, Node and pnpm come as build
dependencies). On Linux it builds only the `morgan` command.

```sh
brew install gustavofsantos/tap/morgan
ln -sfn "$(brew --prefix)/opt/morgan/Morgan.app" /Applications/Morgan.app
claude mcp add --scope user morgan -- morgan mcp
```

The formula builds one release (a `v*` tag on `main`); `brew upgrade morgan` moves to the next one
once the formula points at it. The release steps are in Morgan's `AGENTS.md`.
