# amsdias/tap

Homebrew formulae for [Keet](https://github.com/amsdias/Keet), a low-CPU terminal audio player.

```sh
brew install amsdias/tap/keet-player
```

The formula is named `keet-player` because Homebrew's own `keet` is a different app (a chat client). The command it installs is `keet`.

On macOS it installs the program from Keet's release. On Linux it builds Keet from the release's source code, which takes about a minute.

On Linux, [`cargo install keet`](https://github.com/amsdias/Keet#installation) is the simpler way. With Homebrew, a system with PipeWire needs Homebrew's PipeWire too, or Keet stops with "No such device or address":

```sh
brew install pipewire amsdias/tap/keet-player
```
