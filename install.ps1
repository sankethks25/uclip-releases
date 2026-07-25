# One-command installer for UClip (Windows).
#
#   irm https://raw.githubusercontent.com/sankethks25/uclip-releases/main/install.ps1 | iex
#
# Downloads the latest UClip-Setup.exe and installs it per-user (no admin
# prompt). Override the source repo with:  $env:UCLIP_REPO="owner/name"
# before the pipe.

$ErrorActionPreference = "Stop"

$repo  = if ($env:UCLIP_REPO) { $env:UCLIP_REPO } else { "sankethks25/uclip-releases" }
$asset = "UClip-Setup.exe"
$url   = "https://github.com/$repo/releases/latest/download/$asset"
$dest  = Join-Path $env:TEMP $asset

Write-Host "> Downloading UClip..."
try {
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
} catch {
    Write-Error "Could not download $url`nEnsure repo '$repo' has a latest release with asset '$asset'."
    exit 1
}

Write-Host "> Installing UClip..."
# /VERYSILENT = no wizard; the installer is per-user so there's no UAC prompt.
Start-Process -FilePath $dest -ArgumentList "/VERYSILENT","/SUPPRESSMSGBOXES","/NORESTART" -Wait

Write-Host "> UClip installed. Launch it from the Start menu (or your desktop)."
