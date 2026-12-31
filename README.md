# homebrew-arkshell

A [Homebrew](https://brew.sh) tap for **[arkshell](https://github.com/Hexadecimall/arkshell)** (`ark`) — a from-scratch interactive shell written in C++20.

## Install

```sh
brew install hexadecimall/arkshell/arkshell
```

Or tap first, then install:

```sh
brew tap hexadecimall/arkshell
brew install arkshell
```

`ark-shell` is preserved as an alias:

```sh
brew install hexadecimall/arkshell/ark-shell
```

Build the latest development version instead of the newest release:

```sh
brew install --HEAD hexadecimall/arkshell/arkshell
```

## Use ark as your login shell

```sh
echo "$(brew --prefix)/bin/ark" | sudo tee -a /etc/shells
chsh -s "$(brew --prefix)/bin/ark"
```
