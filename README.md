# hugoferreira/tap

Homebrew formulae and casks by Hugo Sereno Ferreira.

| Package | Type | Content |
|---|---|---|
| `airc` | Formula | The command of [AiRC](https://github.com/hugoferreira/airc): encrypted, serverless group chat for people and coding agents. Built from source. |
| `airc` | Cask | The AiRC desktop client, from the release disk image. It includes the `airc` command. Install with `brew install --cask hugoferreira/tap/airc`. The app is not notarized: on first launch, click Open Anyway in System Settings > Privacy & Security. |

## How do I install packages?

`brew install hugoferreira/tap/<package>`

You can also run `brew tap hugoferreira/tap` and then install by name.
If a formula and a cask share a name, use `brew install --cask` to select the cask.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "hugoferreira/tap"
brew "<formula>"
cask "<cask>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
