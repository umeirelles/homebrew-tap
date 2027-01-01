# Homebrew tap

Install [Relay](https://github.com/umeirelles/relay) on macOS or Linux.

```sh
brew install umeirelles/tap/relay
relay demo --fast
```

The demo runs offline. See the [Relay guide](https://github.com/umeirelles/relay#link-two-open-terminals-preview)
to connect signed-in Codex and Claude Code sessions.

Use the full formula name for upgrades and removal.

```sh
brew upgrade umeirelles/tap/relay
```

Before uninstalling, run `relay hooks remove` in each checkout where you enabled
hooks. Then run `brew uninstall umeirelles/tap/relay`.
