# Roblox Developer Toolkit

A modular collection of reusable **Luau** utilities for Roblox experiences. The project is designed as a practical starting point for developers who want clearer structure, safer server-side logic, and reusable building blocks.

> **Status:** early-stage toolkit. Some modules are starter utilities; persistence, economy, inventory, and gameplay systems must be adapted and tested for each experience. See [Module Status](docs/MODULES.md).

## Features

- Number formatting and validation
- Weighted random selection
- Named event management and localization
- Server-side cooldowns and rate limiting
- Starter currency, transaction, inventory, upgrade, quest, reward, and checkpoint utilities
- DataStore wrapper and basic player-data example
- Client UI, notification, animation, and sound helpers
- Examples, tests, and API documentation

## Repository layout

```text
src/
  Shared/   -- reusable modules safe for client or server
  Server/   -- server-authoritative modules
  Client/   -- LocalScript-facing helpers
examples/   -- example Scripts
tests/      -- lightweight test functions
docs/       -- installation, API, security, and contribution guides
```

## Installation

See [docs/INSTALLATION.md](docs/INSTALLATION.md). In short, map `src/Shared` to a shared ModuleScript folder, `src/Server` to `ServerScriptService`, and `src/Client` to a client-accessible location. Update `require` paths to match your hierarchy.

## Quick examples

### Format a number

```lua
local NumberFormatter = require(game.ReplicatedStorage.Toolkit.Shared.NumberFormatter)
print(NumberFormatter.format(1500000)) -- 1.5M
```

### Start a server cooldown

```lua
local CooldownManager = require(game.ServerScriptService.Toolkit.Server.CooldownManager)

if CooldownManager.Start(player.UserId, "Dash", 3) then
    -- Validate conditions and perform the ability on the server.
end
```

### Add currency

```lua
local CurrencyManager = require(game.ServerScriptService.Toolkit.Server.CurrencyManager)
CurrencyManager.CreateAccount(player.UserId, 100)
CurrencyManager.Add(player.UserId, 25)
print(CurrencyManager.GetBalance(player.UserId)) -- 125
```

## Security

The server must remain authoritative for currency, purchases, inventory, rewards, damage, and cooldowns. Never trust values supplied by a client. Review [docs/SECURITY.md](docs/SECURITY.md) before integrating these modules.

## Tests

Files in `tests/` are simple test functions intended to be run in Roblox Studio or through a test harness. They have not been executed by Roblox in this repository-generation environment. Adapt their `require` paths to your project hierarchy.

## Contributing

Bug reports and pull requests are welcome. Read [docs/CONTRIBUTING.md](docs/CONTRIBUTING.md).

## License

MIT. See [LICENSE](LICENSE).
