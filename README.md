# Shurongo for Homebrew

This community tap distributes [Shurongo](https://github.com/ponickkhan/Shurongo), an open-source SSH, SFTP and S3 client for macOS 14 and later on Apple silicon and Intel.

**Beta software.** This build is ad hoc signed and has no Apple notarization. macOS may block launch. Review the [release notes](https://github.com/ponickkhan/Shurongo/releases/tag/v0.1.0-beta.3) and [Apple’s guidance](https://support.apple.com/en-us/102445) before installing. Back up your data and test with a disposable account.

## Install

If you already installed Shurongo manually, quit the app and move that copy out of Applications before installing with Homebrew.

```sh
brew tap ponickkhan/tap
brew install --cask ponickkhan/tap/shurongo
```

## Update

```sh
brew update
brew upgrade --cask ponickkhan/tap/shurongo
```

## Remove

```sh
brew uninstall --cask ponickkhan/tap/shurongo
brew untap ponickkhan/tap
```

Uninstalling leaves preferences, SSH identities and Keychain items in place.
