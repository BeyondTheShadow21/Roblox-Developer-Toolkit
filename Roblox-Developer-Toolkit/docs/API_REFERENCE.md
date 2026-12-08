# API Reference

This is a concise reference. Read each module's source comments for parameter details.

## Shared

### NumberFormatter
- `NumberFormatter.format(number, options?) -> string`
- Options: `decimals`, `suffixes`, `trimZeros`.

### ValidationManager
- `isFiniteNumber(value)`
- `isInteger(value)`
- `isPositiveNumber(value)`
- `isNonNegativeNumber(value)`
- `isNonEmptyString(value)`
- `requireType(value, expectedType, name?)`
- `clampInteger(value, minimum, maximum)`

### WeightedRandom
- `choose(entries, random?)`
- Entry shape: `{ value = any, weight = number }`.

### EventManager
- `EventManager.new()`
- `:Connect(name, callback)`
- `:Fire(name, ...)`
- `:GetEvent(name)`
- `:Destroy()`

### LocalizationManager
- `LocalizationManager.new(translations, defaultLanguage?)`
- `:SetLanguage(language)`
- `:Get(key, replacements?)`

## Server

### CooldownManager
- `Start(userId, action, duration)`
- `IsActive(userId, action)`
- `GetRemaining(userId, action)`
- `Cancel(userId, action)`
- `ClearUser(userId)`

### CurrencyManager
- `CreateAccount(userId, initialBalance?, currency?)`
- `GetBalance(userId, currency?)`
- `Add(userId, amount, currency?)`
- `Remove(userId, amount, currency?)`
- `Transfer(fromUserId, toUserId, amount, currency?)`
- `SetBalance(userId, amount, currency?)`
- `RemoveAccount(userId)`

### DataStoreManager
- `GetStore(name)`
- `Load(store, key, retries?)`
- `Save(store, key, value, retries?)`
- `Update(store, key, transform, retries?)`

### PlayerDataManager
- `PlayerDataManager.new(storeName?)`
- `:Load(player)`
- `:Get(player)`
- `:Save(player)`
- `:Release(player)`
- `:SaveAndRelease(player)`

### RateLimiter
- `Allow(key, capacity, refillPerSecond, cost?)`
- `Forget(key)`
- `Clear()`

### TransactionManager
- `Transfer(fromUserId, toUserId, amount, currency?)`
- `GetHistory(limit?)`

### InventoryManager
- `Add(userId, itemId, amount?, maxStack?)`
- `Remove(userId, itemId, amount?)`
- `GetCount(userId, itemId)`
- `GetAll(userId)`
- `Clear(userId)`

### UpgradeManager
- `GetCost(baseCost, level, multiplier, maxLevel?)`
- `TryPurchase(balance, level, baseCost, multiplier, maxLevel?)`

### QuestManager
- `Create(questId, objectives)`
- `AddProgress(quest, objectiveId, amount?)`

### RewardManager
- `Build(rewards)`

### CheckpointManager
- `Set(userId, checkpointId)`
- `Get(userId)`
- `Clear(userId)`

### PlayerManager
- `PlayerManager.new(onAdded?, onRemoving?)`
- `:Destroy()`

## Client

### UIManager
- `SetVisible(screenGui, visible)`
- `Toggle(screenGui)`

### NotificationManager
- `Show(textLabel, message, duration?)`

### AnimationManager
- `Play(instance, duration, properties, easingStyle?, easingDirection?)`

### SoundManager
- `Play(sound, volume?)`
- `Stop(sound)`
- `SetVolume(sound, volume)`
