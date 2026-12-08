# Installation

## Recommended: Roblox Studio manual mapping

1. Download the repository as a ZIP from GitHub.
2. In Roblox Studio, create a folder named `Toolkit` in `ReplicatedStorage`.
3. Copy `src/Shared` into `ReplicatedStorage/Toolkit/Shared`.
4. Create `Toolkit` in `ServerScriptService`.
5. Copy `src/Server` into `ServerScriptService/Toolkit/Server`.
6. Copy `src/Client` into `ReplicatedStorage/Toolkit/Client` only if a LocalScript needs those modules. For client-only modules, `StarterPlayerScripts` is also suitable.
7. Update `require` paths in examples to match your chosen placement.

## DataStore testing

For a published test experience, enable Studio Access to API Services in Game Settings > Security. Use a separate test experience/store name. Never test destructive data operations against live player data.

## Important

- `src/Server` modules must only be required by server Scripts or other server ModuleScripts.
- `src/Client` modules are intended for LocalScripts.
- `src/Shared` modules contain logic suitable for either side, but server authority must remain on the server.
