# Shared PowerShell profile for this dotfiles repo
# Place this file at: $HOME\Documents\PowerShell\Microsoft.PowerShell_profile.ps1

$DotfilesRoot = if ($PSScriptRoot) { Split-Path -Parent $PSScriptRoot } else { Join-Path $HOME "dotfiles" }
$ThemePath = Join-Path $DotfilesRoot "powershell\themes\catppuccin.omp.json"

if (Get-Command oh-my-posh -ErrorAction SilentlyContinue) {
    if (Test-Path $ThemePath) {
        oh-my-posh init pwsh --config $ThemePath | Invoke-Expression
    } elseif (Test-Path "$HOME\.catppuccin.omp.json") {
        oh-my-posh init pwsh --config "$HOME\.catppuccin.omp.json" | Invoke-Expression
    } else {
        oh-my-posh init pwsh | Invoke-Expression
    }
}

if (Get-Module -ListAvailable -Name Terminal-Icons) {
    Import-Module Terminal-Icons
}

if (Get-Module -ListAvailable -Name PSReadLine) {
    Import-Module PSReadLine
    Set-PSReadLineKeyHandler -Key Tab -Function Complete
    Set-PSReadLineOption -PredictionViewStyle ListView
}

if (Get-Command winfetch -ErrorAction SilentlyContinue) {
    winfetch
}

# Optional local function (keep if useful for your personal setup)
function start-server {
    C:\Mangos\run-classic\realmd.exe -c C:\Mangos\run-classic\realmd.conf
}

# Chocolatey tab completion support
$ChocolateyProfile = "$env:ChocolateyInstall\helpers\chocolateyProfile.psm1"
if (Test-Path $ChocolateyProfile) {
    Import-Module $ChocolateyProfile
}
