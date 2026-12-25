# gutierrezje/tap

Homebrew formulae by [gutierrezje](https://github.com/gutierrezje).

| Formula | Description |
| ------- | ----------- |
| `diffowl` | [DiffOwl](https://github.com/gutierrezje/diffowl), a local AI code review CLI |

## Install

Use the full name. Homebrew asks you to trust the formula the first time:

```bash
brew install gutierrezje/tap/diffowl
```

In a `Brewfile`:

```ruby
brew "gutierrezje/tap/diffowl", trusted: true
```

If you already installed DiffOwl with Homebrew's npm, remove that copy first:

```bash
"$(brew --prefix)/bin/npm" uninstall --global diffowl
```
