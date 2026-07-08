# BHGraph standalone installer for Windows (PowerShell).
#
# Downloads a self-contained bundle (a vendored Node runtime + the app) from
# GitHub Releases. No Node.js, no build tools required.
#
#   irm https://raw.githubusercontent.com/BharanitharanKR/BHgraph/main/install.ps1 | iex
#
# Upgrade with `bhgraph upgrade` (or just re-run this). To uninstall: remove
# $env:LOCALAPPDATA\bhgraph and drop its \current\bin entry from your user PATH.
#
# Environment:
#   BHGRAPH_VERSION      release tag to install (default: latest)
#   BHGRAPH_INSTALL_DIR  install location (default: %LOCALAPPDATA%\bhgraph)

$ErrorActionPreference = 'Stop'
$repo = 'BharanitharanKR/BHgraph'
$installDir = if ($env:BHGRAPH_INSTALL_DIR) { $env:BHGRAPH_INSTALL_DIR } else { Join-Path $env:LOCALAPPDATA 'bhgraph' }

# 1. Detect architecture -> target matching the release archives.
$arch = if ([System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture -eq 'Arm64') { 'arm64' } else { 'x64' }
$target = "win32-$arch"

# 2. Resolve the version (latest release unless pinned).
$version = $env:BHGRAPH_VERSION
if (-not $version) {
  $version = (Invoke-RestMethod "https://api.github.com/repos/$repo/releases/latest").tag_name
}
if (-not $version) { throw "bhgraph: could not resolve latest version; set BHGRAPH_VERSION." }

# 3. Download + extract the bundle into a stable 'current' dir (overwritten on upgrade).
$url = "https://github.com/$repo/releases/download/$version/bhgraph-$target.zip"
Write-Host "Installing BHGraph $version ($target)..."
$tmp = Join-Path $env:TEMP ("cg-" + [guid]::NewGuid().ToString())
New-Item -ItemType Directory -Force -Path $tmp | Out-Null
$zip = Join-Path $tmp 'cg.zip'
Invoke-WebRequest -Uri $url -OutFile $zip

$dest = Join-Path $installDir 'current'
if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
New-Item -ItemType Directory -Force -Path $dest | Out-Null
Expand-Archive -Path $zip -DestinationPath $dest -Force
# Archives contain a top-level bhgraph-<target>\ dir; flatten it.
$inner = Join-Path $dest "bhgraph-$target"
if (Test-Path $inner) {
  Get-ChildItem -Force $inner | Move-Item -Destination $dest -Force
  Remove-Item -Recurse -Force $inner
}
Remove-Item -Recurse -Force $tmp

# 4. Put the launcher dir on the user's PATH.
$binDir = Join-Path $dest 'bin'
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (($userPath -split ';') -notcontains $binDir) {
  [Environment]::SetEnvironmentVariable('Path', "$binDir;$userPath", 'User')
  Write-Host "Added $binDir to your PATH (restart your terminal to pick it up)."
}

Write-Host "Installed to $dest"

# 5. Warn if a different bhgraph earlier on PATH will shadow this install.
# Most often a stale `npm i -g bhgraph`, whose launcher keeps
# running its own version-pinned bundle — so `bhgraph --version` disagrees
# with what we just installed (issue #1071). Check both the persisted PATH a
# fresh shell sees (Machine + User) and this session's PATH (catches dirs a
# shell profile injects, e.g. conda / npm).
$expected = Join-Path $binDir 'bhgraph.cmd'
function Find-FirstBHgraph([string]$pathStr) {
  foreach ($dir in ($pathStr -split ';')) {
    if (-not $dir) { continue }
    foreach ($leaf in @('bhgraph.cmd', 'bhgraph.exe', 'bhgraph.bat', 'bhgraph.ps1')) {
      $cand = Join-Path $dir $leaf
      if (Test-Path -LiteralPath $cand) { return $cand }
    }
  }
  return $null
}
$machinePath = [Environment]::GetEnvironmentVariable('Path', 'Machine')
$freshPath = ((@($machinePath, [Environment]::GetEnvironmentVariable('Path', 'User')) | Where-Object { $_ }) -join ';')
$shadow = $null
foreach ($winner in @((Find-FirstBHgraph $env:Path), (Find-FirstBHgraph $freshPath))) {
  if ($winner -and ($winner -ne $expected)) { $shadow = $winner; break }
}
if ($shadow) {
  Write-Warning "Another bhgraph is earlier on your PATH and will run instead of this install:"
  Write-Warning "  $shadow"
  Write-Warning "  (this install: $expected)"
  Write-Warning "If 'bhgraph --version' shows an unexpected version, remove the other copy"
  Write-Warning "(e.g. 'npm rm -g bhgraph') or put '$binDir' first on your PATH."
}

Write-Host "Run: bhgraph --help"
