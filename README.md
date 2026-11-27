# Schereo's Homebrew tap

Homebrew casks for [LocalVoice](https://github.com/Schereo/localvoice), free and
fully local dictation for Apple Silicon Macs.

## Install

```sh
brew install --cask schereo/tap/localvoice
```

Installing by the full name trusts only this cask, so no separate `brew trust`
is needed. To use the short name instead:

```sh
brew tap schereo/tap
brew trust --cask schereo/tap/localvoice
brew install --cask localvoice
```

Requires an Apple Silicon Mac with macOS 15 or later. The app is signed with a
Developer ID and notarized by Apple. After installing, open LocalVoice and
follow **Set Up Permissions…**; download a model under **Models…**.

## Update and uninstall

```sh
brew upgrade --cask localvoice
brew uninstall --cask localvoice
```

`brew uninstall --zap --cask localvoice` also removes the settings
(`~/.config/localvoice`) and the downloaded models
(`~/Library/Application Support/LocalVoice`).

New LocalVoice releases update the cask automatically from the release workflow
in [Schereo/localvoice](https://github.com/Schereo/localvoice).
