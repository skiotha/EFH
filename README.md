# EFH — Escape from Hallowfall

A World of Warcraft mini-game addon.

## Project Structure

```
EFH/
├── EFH.toc          -- Addon manifest (load order, metadata, SavedVariables)
├── EFH.lua          -- Entry point: event frame, PLAYER_LOGIN, slash command
├── Core.lua         -- Core logic module placeholder
└── UI.lua           -- UI module placeholder
.github/
└── copilot-instructions.md  -- Copilot project guidance
```

## Installation

Create a directory symlink from your WoW AddOns folder to the `EFH/` subfolder
in this repo (run as Administrator):

```powershell
New-Item -ItemType Junction `
    -Path "C:\Program Files (x86)\World of Warcraft\_retail_\Interface\AddOns\EFH" `
    -Target "D:\proj\EFH\EFH"
```

Then restart the client or `/reload` in-game. Type `/efh` to verify the addon
loaded.

## Development

- **Entry point**: `EFH.lua` registers a hidden frame that listens for
  `PLAYER_LOGIN`. All other modules are loaded via the `.toc` file order.
- **SavedVariables**: `EFHDB` persists across sessions. Initialised on first
  login in `EFH.lua`.
- **Slash command**: `/efh` is registered on load for quick testing.
