# Security notes

- Treat every client RemoteEvent argument as untrusted.
- Validate ownership, distance, cooldowns, inventory, price, and permissions on the server.
- Never let the client choose an authoritative reward, damage amount, balance, or item price.
- Use rate limiting in addition to validation.
- Do not expose DataStore keys, private server state, or secrets to clients.
- DataStore retries do not guarantee a write will succeed. Handle failure explicitly.
- The included PlayerDataManager is a starter example, not a full profile-locking solution. For high-value persistent economies, implement session locking and reconciliation or adopt a reputable profile service.
- Keep transaction and purchase logic server-authoritative.
