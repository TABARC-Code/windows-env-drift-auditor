# TABARC-Code
param([string]$OutDir="snapshots")

if(-not (Test-Path $OutDir)){New-Item -ItemType Directory -Path $OutDir|Out-Null}
$ts=Get-Date -Format "yyyyMMdd_HHmmss"
$out=Join-Path $OutDir "env_$ts.json"

$data=[ordered]@{
  machine=$env:COMPUTERNAME
  user=$env:USERNAME
  time=(Get-Date)
  env=Get-ChildItem Env: | Sort Name
  path=$env:PATH -split ';'
  programs=Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* -ErrorAction SilentlyContinue |
    Select DisplayName, DisplayVersion
  tasks=Get-ScheduledTask -ErrorAction SilentlyContinue | Select TaskName, State
}

$data | ConvertTo-Json -Depth 6 | Set-Content $out -Encoding UTF8
Write-Host "Wrote $out"
