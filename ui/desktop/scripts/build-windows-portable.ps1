# Builds a portable (no installer) Windows x64 Hansa desktop app.
#
# Mirrors the build steps of .github/workflows/bundle-windows.yml, without
# signing or the NSIS installer, which shares its install ID with upstream
# goose and could replace an existing goose installation.
#
# Run from any folder inside the repository:
#   powershell -ExecutionPolicy Bypass -File ui\desktop\scripts\build-windows-portable.ps1
#
# Output: ui\desktop\out\Goose-win32-x64\ (folder and Goose.exe keep their
# internal names until Stage 2; launch it with Hansa.cmd in that folder).

$ErrorActionPreference = 'Stop'

$desktopDir = Resolve-Path (Join-Path $PSScriptRoot '..')
$repoRoot = Resolve-Path (Join-Path $desktopDir '..\..')

function Need([string]$command, [string]$hint) {
  if (-not (Get-Command $command -ErrorAction SilentlyContinue)) {
    throw "Missing prerequisite '$command'. $hint"
  }
}

function Run([string]$exe, [string[]]$arguments) {
  & $exe @arguments
  if ($LASTEXITCODE -ne 0) { throw "'$exe $($arguments -join ' ')' failed with exit code $LASTEXITCODE" }
}

Write-Host '== Checking prerequisites'
Need git 'winget install -e --id Git.Git'
Need rustup 'winget install -e --id Rustlang.Rustup'
Need cmake 'winget install -e --id Kitware.CMake'
Need node 'Install Node.js 24 (24.22.3 or newer 24.x) from https://nodejs.org'
Need pnpm 'npm install -g pnpm@10.30.3'

$nodeVersion = [version]((node --version).TrimStart('v'))
if ($nodeVersion.Major -ne 24 -or $nodeVersion -lt [version]'24.22.3') {
  throw "Node $nodeVersion found; the desktop app requires Node ^24.22.3."
}

$vswhere = Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio\Installer\vswhere.exe'
$hasMsvc = (Test-Path $vswhere) -and
  (& $vswhere -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath)
if (-not $hasMsvc) {
  throw 'Missing Visual Studio C++ build tools. winget install -e --id Microsoft.VisualStudio.2022.BuildTools --override "--wait --passive --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"'
}

if (-not $env:LIBCLANG_PATH) {
  $defaultLlvm = Join-Path $env:ProgramFiles 'LLVM\bin'
  if (-not (Test-Path (Join-Path $defaultLlvm 'libclang.dll'))) {
    throw 'Missing LLVM (libclang.dll). winget install -e --id LLVM.LLVM, or set LIBCLANG_PATH.'
  }
  $env:LIBCLANG_PATH = $defaultLlvm
}

Write-Host '== Building the Rust backend (goose.exe, toolchain pinned by rust-toolchain.toml)'
Push-Location $repoRoot
try {
  Run rustup @('target', 'add', 'x86_64-pc-windows-msvc')
  Run cargo @('build', '--release', '--target', 'x86_64-pc-windows-msvc', '-p', 'goose-cli', '--bin', 'goose')
} finally {
  Pop-Location
}

$binDir = Join-Path $desktopDir 'src\bin'
New-Item -ItemType Directory -Force $binDir | Out-Null
$backend = Join-Path $binDir 'goose.exe'
# Never overwrite a binary in place (see AGENTS.md): remove first, then copy.
Remove-Item -Force $backend -ErrorAction SilentlyContinue
Copy-Item (Join-Path $repoRoot 'target\x86_64-pc-windows-msvc\release\goose.exe') $backend

Write-Host '== Building the Electron desktop app'
Push-Location $desktopDir
try {
  $env:ELECTRON_PLATFORM = 'win32'
  $env:ELECTRON_ARCH = 'x64'
  Run pnpm @('install', '--frozen-lockfile')
  Run node @('scripts/build-main.js')
  Run node @('scripts/prepare-platform-binaries.js')
  Run pnpm @('run', 'make', '--platform=win32', '--arch=x64')

  $appDir = Join-Path $desktopDir 'out\Goose-win32-x64'
  $resourcesBin = Join-Path $appDir 'resources\bin'
  New-Item -ItemType Directory -Force $resourcesBin | Out-Null
  Copy-Item -Recurse -Force (Join-Path $binDir '*') $resourcesBin

  # Updates are disabled in the app (src/updates.ts); the variable is a second
  # guard in case that flag is ever turned back on before Stage 2.
  Set-Content -Encoding ascii (Join-Path $appDir 'Hansa.cmd') @'
@echo off
set GOOSE_DISABLE_AUTO_DOWNLOAD=1
start "" "%~dp0Goose.exe" %*
'@
} finally {
  Pop-Location
}

Write-Host ''
Write-Host "Hansa portable app: $appDir"
Write-Host "Launch:             $(Join-Path $appDir 'Hansa.cmd')"
Get-ChildItem (Join-Path $desktopDir 'out\make') -Recurse -Filter *.zip -ErrorAction SilentlyContinue |
  ForEach-Object { Write-Host "Portable zip:       $($_.FullName)" }
