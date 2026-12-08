# Module status

The toolkit intentionally separates complete starter utilities from systems that require game-specific design.

| Module | Status | Notes |
|---|---|---|
| NumberFormatter | Starter-ready | Compact number formatting |
| ValidationManager | Starter-ready | Reusable validators |
| WeightedRandom | Starter-ready | Weighted selection |
| EventManager | Starter-ready | Named BindableEvent registry |
| LocalizationManager | Starter-ready | Dictionary localization |
| CooldownManager | Starter-ready | In-memory server cooldowns |
| CurrencyManager | Starter-ready | In-memory ledger; persist profile data separately |
| RateLimiter | Starter-ready | Token bucket |
| TransactionManager | Basic | In-memory history only |
| InventoryManager | Basic | In-memory inventory |
| UpgradeManager | Basic | Cost curve and purchase calculation |
| QuestManager | Basic | Objective progress state |
| RewardManager | Basic | Validates reward payloads |
| CheckpointManager | Basic | In-memory checkpoint IDs |
| PlayerManager | Starter-ready | Player lifecycle connections |
| DataStoreManager | Starter-ready | Bounded retry wrapper |
| PlayerDataManager | Example | No session lock/reconciliation |
| UIManager | Basic | ScreenGui visibility |
| NotificationManager | Basic | TextLabel notification |
| AnimationManager | Basic | Tween wrapper |
| SoundManager | Basic | Sound playback wrapper |

Do not treat an in-memory module as persistent across server restarts. Add persistence and lifecycle handling in your experience where needed.
