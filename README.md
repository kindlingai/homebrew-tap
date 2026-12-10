# kindlingai/homebrew-tap

Official Homebrew tap for Kindling AI command-line tools.

## Install

```sh
brew tap kindlingai/tap
brew trust kindlingai/tap
brew install kindling
```

Or install in one step after trusting the tap:

```sh
brew trust kindlingai/tap
brew install kindlingai/tap/kindling
```

## Optional background service

Start or stop the local `kindling` daemon with Homebrew services:

```sh
brew services start kindling
brew services stop kindling
```

## Upgrade

```sh
brew update
brew upgrade kindlingai/tap/kindling
```

## License

This tap is licensed under the [MIT License](LICENSE). See [kindlingai/cli](https://github.com/kindlingai/cli) for the `kindling` source code and its dual MIT / Apache-2.0 license.
