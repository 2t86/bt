# Budget Tracker

A simple command-line budget tracker written in Bash and SQLite.

## Features

- Track income and expenses across multiple bank accounts
- Transfer money between accounts
- View balance by account or total
- Filter transactions by date, bank, or tag
- Monthly summaries with expense breakdowns
- Edit or delete transactions
- View upcoming transactions

## Installation

1. Clone this repository
2. Add the script to your PATH:

```bash
# Add to ~/.bashrc or ~/.zshrc
export PATH="~/bt/bin:$PATH"

# Or create a symlink
sudo ln -s ~/bt/bin/budget-tracker /usr/local/bin/bt
```

3. Make the script executable:

```bash
chmod +x ~/bt/bin/budget-tracker
```

## Database

Transactions are stored in SQLite database at `~/.budget-tracker.sqlite`

## Usage

### Add income
```bash
bt add <bank> <amount> <tag> [--date YYYY-MM-DD]
```

Example:
```bash
bt add mufg 250000 salary
```

### Record expense
```bash
bt pay <bank> <amount> <tag> [--date YYYY-MM-DD]
```

Example:
```bash
bt pay mufg 5000 jcb --date 2025-10-28
```

### Transfer between banks
```bash
bt move <from_bank> <to_bank> <amount> [tag] [--date YYYY-MM-DD]
```

Example:
```bash
bt move mufg savings 50000 saving --date 2025-11-01
```

### View balance
```bash
bt balance [bank] [--date YYYY-MM-DD]
```

Examples:
```bash
bt balance              # Show all balances
bt balance mufg         # Show specific bank
bt balance --date 2025-11-01  # Predict future balance
```

### List transactions
```bash
bt list [--from YYYY-MM-DD] [--to YYYY-MM-DD] [--bank <name>] [--tag <name>] [--limit N]
```

Examples:
```bash
bt list                          # Show last 50 transactions
bt list --bank mufg              # Filter by bank
bt list --tag salary --limit 10  # Filter by tag
```

### Monthly summary
```bash
bt summary [--month YYYY-MM] [--from YYYY-MM-DD] [--to YYYY-MM-DD] [--bank <name>]
```

Example:
```bash
bt summary --month 2025-10
```

### Edit or delete
```bash
bt edit <id>    # Edit transaction
bt delete <id>  # Delete transaction
```

Use `bt list` to see transaction IDs.

### View upcoming transactions
```bash
bt upcoming [--days N]
```

Example:
```bash
bt upcoming --days 14  # Show next 14 days
```

## Requirements

- Bash
- SQLite3
- Standard Unix tools (date, sha1sum, etc.)

## License

MIT
