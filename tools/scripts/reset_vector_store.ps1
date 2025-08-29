param(
    [string]$Path = "datastore/chroma"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Resolve target path relative to repo root (two levels up from tools/scripts)
$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..\..")
$target = Join-Path $repoRoot $Path

if (Test-Path -LiteralPath $target) {
    Write-Host "Removing vector store at $target"
    Remove-Item -LiteralPath $target -Recurse -Force
}

Write-Host "Creating $target"
New-Item -ItemType Directory -Force -Path $target | Out-Null
Write-Host "Vector store reset at $target"
