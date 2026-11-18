param([Parameter(Mandatory = $true)][string]$FixturePath)

$ErrorActionPreference = 'Stop'
$fixtureAcl = [System.IO.File]::GetAccessControl($FixturePath)
[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($fixtureAcl.Sddl))
