# Windows Neovim + PowerShell Dotfiles

This repo contains a shareable setup for:

- Neovim config
- coc.nvim clangd settings
- PowerShell profile
- Oh My Posh theme
- Bootstrap script for dependency install and file deployment

## Structure

- nvim/init.vim
- nvim/coc-settings.json
- powershell/Microsoft.PowerShell_profile.ps1
- powershell/powershell.config.json
- powershell/themes/catppuccin.omp.json
- scripts/bootstrap.ps1

## Quick Start (Windows)

1. Clone this repo anywhere.
2. Open PowerShell as your user.
3. Run:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\bootstrap.ps1
```

4. Restart PowerShell.
5. Open Neovim and run:

```vim
:PlugInstall
:TSInstall c cpp
:CocInstall coc-clangd coc-python
```

## Notes

- If you do not want automatic module/package installs, run:

```powershell
.\scripts\bootstrap.ps1 -SkipModules
```

- The profile uses safe/guarded module imports so startup does not fail if optional modules are missing.
