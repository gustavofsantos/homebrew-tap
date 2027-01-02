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

## Morgan Issues

An issue tracker for you and your local agents, the first app of Morgan V4. It has no release yet, so
the formula builds the `main` branch on your Mac (Rust comes as a build dependency). The
repository is private: git needs access to it (`gh auth setup-git`).

```sh
brew install --HEAD gustavofsantos/tap/morgan-issues
ln -sfn "$(brew --prefix)/opt/morgan-issues/Morgan Issues.app" "/Applications/Morgan Issues.app"
brew upgrade --fetch-HEAD morgan-issues
```

## mem1

[mem1](https://github.com/gustavofsantos/mem1) is a long-term memory for you and your coding agents.
The command is `m1`. The formula uses prebuilt archives for Intel and ARM64 on macOS and Linux.

```sh
brew install gustavofsantos/tap/mem1
m1 guide
```

After a release of mem1 is published, this moves the formula to it:

```sh
gh workflow run mem1.yml -R gustavofsantos/homebrew-tap
```

## i5

[i5](https://github.com/gustavofsantos/issues) is a small issue tracker for the terminal, shared by you
and your coding agents. The formula uses prebuilt archives for Intel and ARM64 on macOS and Linux.

```sh
brew install gustavofsantos/tap/i5
i5 guide
```

After a release of i5 is published, this moves the formula to it:

```sh
gh workflow run i5.yml -R gustavofsantos/homebrew-tap
```
