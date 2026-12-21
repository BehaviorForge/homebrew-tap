# BehaviorForge Homebrew tap

Install [ForgeHand](https://github.com/BehaviorForge/forgehand) for iOS, Android and Godot development on macOS or Linux. Homebrew supplies the Python interpreter and installs the verified release wheel in its own environment. No project checkout, pipx or shell activation is needed.

```sh
brew tap behaviorforge/tap
brew install behaviorforge/tap/forgehand
forgehand --version
forgehand doctor
forgehand inspect . --json
```

## Upgrade

```sh
brew update
brew upgrade behaviorforge/tap/forgehand
```

A normal `brew upgrade` also includes ForgeHand. Updating the tap alone refreshes definitions. It does not upgrade the installed binary.

## Remove

```sh
brew uninstall behaviorforge/tap/forgehand
brew untap behaviorforge/tap
```

## Maintenance

Check `brew livecheck behaviorforge/tap/forgehand` for new stable releases. Release automation opens a tracking issue when a new wheel is available. Update the formula URL, version and SHA-256 together through a PR with `Closes #N`. The integrity check validates the release wheel without installing it. A reviewed formula change makes the new version available to Homebrew users.

[MIT license](LICENSE)
