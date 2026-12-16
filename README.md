# homebrew-bookkeeper

Homebrew tap for BookKeeper CLI - personal bookkeeping tool

## Installation

Since this is a private repository, you need to add the tap using SSH:

```bash
brew tap RomanKrivetsky/bookkeeper git@github.com:RomanKrivetsky/homebrew-bookkeeper.git
brew trust RomanKrivetsky/bookkeeper
brew install bookkeeper
```

## Usage

```bash
# Show version and build info
bookkeeper --version

# Run CLI
bookkeeper
```

## Uninstall

```bash
brew uninstall bookkeeper
brew untap RomanKrivetsky/bookkeeper
```

## Development

For more information about BookKeeper, visit the [main repository](https://github.com/RomanKrivetsky/bookkeeper)
