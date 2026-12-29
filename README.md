# dotfiles

Neovim, tmux and shell config for Linux and native Windows.

| File | Linux | Windows |
|---|---|---|
| `init.lua`, `lua/` | `~/.config/nvim` | `%LOCALAPPDATA%\nvim` |
| `tmux.conf` | `~/.tmux.conf` (tmux) | loaded by `~\.tmux.conf` ([psmux](https://github.com/psmux/psmux)) |
| `bashrc` | `~/.bashrc` | not used |
| `windows/profile.ps1` | not used | loaded by the PowerShell 7 profile |

## Windows

Preview the changes, then run it:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 -WhatIf
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

Open a new terminal afterwards. Run `nvim` once to install the plugins, then
`psmux` for a tmux session. `nvim` also works from cmd.

- Add `-SkipPackages` to link the configs without installing anything.
- The links point at this folder, so run the script again if you move it.
- Compiling the Treesitter parsers needs a C compiler, such as Visual Studio
  Build Tools with the C++ workload.
- `luacheck` is not on winget. Lua linting is skipped if it is missing.

## Linux

Needs Neovim 0.12+, tmux 3.1+, `ripgrep`, a C compiler and `tree-sitter-cli`
0.26.1+ (from a package manager, not npm).

## Undoing the Windows setup

1. Remove the link with `cmd /c rmdir "%LOCALAPPDATA%\nvim"`. This leaves this
   folder alone.
2. Delete `~\.tmux.conf`.
3. Remove the `# dotfiles` lines from your PowerShell 7 profile.
4. Rename any `*.bak-<date>` files back.
