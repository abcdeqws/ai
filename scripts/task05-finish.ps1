# Task 05 finish: inject key + model test + doctor (no secret output)
$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
$env:Path = "C:\Users\86135\.local\bin;$env:Path"
$env:HERMES_HOME = Join-Path $Root 'workspace'

& (Join-Path $PSScriptRoot 'task05-inject-key.ps1')

Set-Location $Root
Write-Output '=== model test ==='
& (Join-Path $Root '.venv\Scripts\python.exe') (Join-Path $PSScriptRoot 'task05-model-test.py')
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Output '=== doctor ==='
& (Join-Path $Root 'run.ps1') doctor
exit $LASTEXITCODE
