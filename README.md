# homebrew-kns

Homebrew tap for [kns](https://github.com/Cmoen11/kns), a keyboard-first Kubernetes desktop app (Apple Silicon).

```sh
brew tap cmoen11/kns
brew trust cmoen11/kns   # newer Homebrew asks before loading casks from third-party taps
brew install --cask kns
```

This also puts `kns-mcp` on your PATH. The app updates itself; `brew upgrade --cask --greedy kns` works too.

`Casks/kns.rb` is updated by the kns release workflow on every release.
