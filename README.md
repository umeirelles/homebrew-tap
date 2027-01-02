# Homebrew tap

Install [Relay](https://github.com/umeirelles/relay) on macOS or Linux.

```sh
brew install umeirelles/tap/relay
relay --version
```

Install once. Run `relay` at each Git project root to review the local hooks.
Open or resume two Claude Code or Codex chats there. Choose the
**reviewer** first, then the **implementer**. Press **y** to connect.

Use `relay log` in another terminal to check deliveries and pauses.
See the [Relay guide](https://github.com/umeirelles/relay#connect) for controls.

## Upgrade

Disconnect each Homebrew pair with **Ctrl+C**. When upgrading from 0.5.x,
run `relay remove` in each configured checkout first.

```sh
brew update
brew upgrade umeirelles/tap/relay
```

Run `relay` in each checkout to set up the new hooks.

## Uninstall

Run `relay remove` in each configured checkout before running
`brew uninstall umeirelles/tap/relay`. This preserves chat history.
