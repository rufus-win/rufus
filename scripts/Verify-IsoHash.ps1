param([Parameter(Mandatory)][string]$IsoPath, [string]$ExpectedSha256 = "")
if (-not (Test-Path $IsoPath)) { Write-Error "ISO not found: $IsoPath"; exit 1 }
$actual = (Get-FileHash -Path $IsoPath -Algorithm SHA256).Hash
$match = if ($ExpectedSha256) { $actual -ieq $ExpectedSha256 } else { $null }
[PSCustomObject]@{ File = (Split-Path $IsoPath -Leaf); SHA256 = $actual; Matches = $match }
