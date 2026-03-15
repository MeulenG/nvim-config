param(
    [switch]$SkipModules
)

$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $PSScriptRoot
$NvimSource = Join-Path $RepoRoot 'nvim'
$PwshSource = Join-Path $RepoRoot 'powershell'

$NvimTarget = Join-Path $env:LOCALAPPDATA 'nvim'
$PwshTarget = Join-Path $HOME 'Documents\PowerShell'

New-Item -ItemType Directory -Path $NvimTarget -Force | Out-Null
New-Item -ItemType Directory -Path $PwshTarget -Force | Out-Null
New-Item -ItemType Directory -Path (Join-Path $PwshTarget 'themes') -Force | Out-Null

Copy-Item (Join-Path $NvimSource 'init.vim') (Join-Path $NvimTarget 'init.vim') -Force
Copy-Item (Join-Path $NvimSource 'coc-settings.json') (Join-Path $NvimTarget 'coc-settings.json') -Force

Copy-Item (Join-Path $PwshSource 'Microsoft.PowerShell_profile.ps1') (Join-Path $PwshTarget 'Microsoft.PowerShell_profile.ps1') -Force
Copy-Item (Join-Path $PwshSource 'powershell.config.json') (Join-Path $PwshTarget 'powershell.config.json') -Force
if (Test-Path (Join-Path $PwshSource 'themes\catppuccin.omp.json')) {
    Copy-Item (Join-Path $PwshSource 'themes\catppuccin.omp.json') (Join-Path $PwshTarget 'themes\catppuccin.omp.json') -Force
}

if (-not $SkipModules) {
    if (Get-Command winget -ErrorAction SilentlyContinue) {
        winget install --id JanDeDobbeleer.OhMyPosh -e --silent --accept-source-agreements --accept-package-agreements
        winget install --id LLVM.LLVM -e --silent --accept-source-agreements --accept-package-agreements
    }

    if (Get-Command npm -ErrorAction SilentlyContinue) {
        npm install -g tree-sitter-cli
    }

    if (Get-Command Install-Module -ErrorAction SilentlyContinue) {
        Set-PSRepository PSGallery -InstallationPolicy Trusted
        Install-Module Terminal-Icons -Scope CurrentUser -Force -AllowClobber
        Install-Module PSReadLine -Scope CurrentUser -Force -AllowClobber
    }
}

Write-Host 'Dotfiles bootstrap complete.' -ForegroundColor Green
Write-Host 'Restart PowerShell and Neovim to load new config.' -ForegroundColor Yellow
