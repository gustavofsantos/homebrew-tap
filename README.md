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
brew install --HEAD gustavofsantos/tap/morgan
ln -sfn "$(brew --prefix)/opt/morgan/Morgan.app" /Applications/Morgan.app
claude mcp add --scope user morgan -- morgan mcp
```

`--HEAD` builds the newest commit on `develop`. Once a release is tagged, the formula gets a stable
`url` (tag and commit) and plain `brew install gustavofsantos/tap/morgan` builds that release; the
release steps are in Morgan's `AGENTS.md`.
