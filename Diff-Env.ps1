# TABARC-Code
param(
  [Parameter(Mandatory=$true)][string]$Old,
  [Parameter(Mandatory=$true)][string]$New
)

$o=Get-Content $Old -Raw|ConvertFrom-Json
$n=Get-Content $New -Raw|ConvertFrom-Json

Write-Host "Comparing $Old -> $New"

Compare-Object $o.path $n.path -PassThru | ForEach-Object{
  Write-Host "PATH drift:" $_
}
