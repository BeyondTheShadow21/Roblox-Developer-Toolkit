# Roblox-Developer-Toolkit
A free and open-source toolkit designed to help Roblox developers build games more efficiently.


# Roblox Developer Toolkit

A free and open-source collection of reusable Luau modules and development tools designed to help Roblox developers build better games.

## Features

### Number Formatter
Format large numbers using compact suffixes.

Examples:
- 1000 -> 1K
- 1500 -> 1.5K
- 1000000 -> 1M
- 2500000 -> 2.5M

Location: `src/Shared/NumberFormatter.lua`

### Cooldown Manager
Manage cooldowns for player abilities and actions.

Features:
- Start cooldowns
- Check active cooldowns
- Get remaining time
- Cancel cooldowns
- Clear all cooldowns for a player

Location: `src/Shared/CooldownManager.lua`

## Project Structure

```text
Roblox-Developer-Toolkit/
|
|-- src/
|   |-- Shared/
|       |-- NumberFormatter.lua
|       |-- CooldownManager.lua
|
|-- README.md
```

## Installation

1. Download or clone this repository.
2. Import the Lua modules into Roblox Studio.
3. Place shared modules in ReplicatedStorage.
4. Require the modules from your scripts.

## Example Usage

### Number Formatter

```lua
local NumberFormatter = require(path.To.NumberFormatter)

print(NumberFormatter.format(1500000))
-- Output: 1.5M
```

### Cooldown Manager

Use this module from server-side scripts.

```lua
local CooldownManager = require(path.To.CooldownManager)

local playerId = 123456

if CooldownManager.start(playerId, "Dash", 3) then
    print("Dash activated!")
else
    print("Dash is on cooldown!")
end
```

## Roadmap

- [x] Number Formatter
- [x] Cooldown Manager
- [ ] Currency Manager
- [ ] Inventory System
- [ ] Data Management
- [ ] UI Generator
- [ ] Ability System
- [ ] Documentation and tests

## Contributing

Contributions, bug reports and suggestions are welcome.

Please open an issue before submitting major changes.

## License

This project is released under the MIT License.

