# robosled/homebrew-tap

Homebrew formulae for [Robosled](https://github.com/robosled/robosled) (formerly coreslot).

```sh
brew install robosled/tap/robosled
```

The formula installs Robosled's prebuilt release archive for the machine (macOS on Apple silicon, Linux
on x86_64 and arm64), with its bash, zsh and fish completions.

`coreslot` is deprecated: until 2027-12-14 it still installs 0.19.0, and `brew` points to `robosled`,
which reads none of coreslot's files. From that date Homebrew disables it: `brew install`, `reinstall`
and `upgrade` refuse it, while an installed binary keeps running. The steps to move are in Robosled's
[changelog](https://github.com/robosled/robosled/blob/v1.0.0/CHANGELOG.md#v100-2026-12-14).

The menu bar app, [Robosled](https://github.com/robosled/robosled-menubar), is a cask:

```sh
brew install --cask robosled/tap/robosled-menubar
```

It installs `Robosled.app`, signed and notarised, from its GitHub release, and looks for the `robosled`
binary in `~/.local/bin`, `/opt/homebrew/bin`, `/usr/local/bin` and its own `PATH`; choose another binary in
the app's Settings.

`coreslot-menubar` is deprecated in the same way: until 2027-12-15 it still installs `coreslot.app` 0.3.1,
and `brew` points to `robosled-menubar`. The two are separate apps with separate settings: install
`robosled-menubar`, then `brew uninstall --cask coreslot-menubar`.
