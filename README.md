# Homebrew tap

Install [Relay](https://github.com/umeirelles/relay) on macOS or Linux.

```sh
brew install umeirelles/tap/relay
relay --version
```

Open two Codex or Claude Code chats in Herdr at the same Git project root.
Run `relay` in a third pane and review the local hook setup. Use **↑/↓**
and **Enter** to choose the **reviewer first**, then the **implementer**.
Press **y** to connect. See the [Relay guide](https://github.com/umeirelles/relay#connect-two-chats)
for setup and controls.

## Upgrade

Disconnect active pairs with **Ctrl+C** in the Relay pane.

```sh
brew update
brew upgrade umeirelles/tap/relay
```

If you used 0.5.0 hooks, run `relay remove` after upgrading in each affected
checkout. Run `relay` to install the new hooks, then reopen the chats.
Removing hooks leaves existing conversation history intact.

## Uninstall

Run `relay remove` in each configured checkout before running
`brew uninstall umeirelles/tap/relay`.
