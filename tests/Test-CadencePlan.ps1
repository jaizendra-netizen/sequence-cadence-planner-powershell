$ErrorActionPreference = 'Stop'
Import-Module (Join-Path $PSScriptRoot '..' 'CadencePlan' 'CadencePlan.psd1') -Force
$script:fail = 0
function Check([string]$name, [bool]$ok) { if ($ok) { "ok   $name" } else { "FAIL $name"; $script:fail++ } }

$p = @(New-CadencePlan -Start 2026-12-01 -Offsets 0, 2, 5, 9 -Channels email, linkedin, email, call)
Check 'four steps' ($p.Count -eq 4)
Check 'dates skip weekends' (($p.Date -join ',') -eq '2026-12-01,2026-12-03,2026-12-08,2026-12-14')
Check 'no weekend date' (-not ($p | Where-Object Weekday -in 'Saturday', 'Sunday'))
Check 'channel kept' ($p[3].Channel -eq 'call')
$w = @(New-CadencePlan -Start 2026-11-28 -Offsets 0, 1)
Check 'weekend start moves to Monday' (($w.Date -join ',') -eq '2026-11-30,2026-12-01')
$h = @(New-CadencePlan -Start 2026-12-23 -Offsets 0, 2 -Skip 2026-12-25)
Check 'holiday skipped' (($h.Date -join ',') -eq '2026-12-23,2026-12-28')
Check 'next business day' ((Get-NextBusinessDay -Date 2026-11-29).ToString('yyyy-MM-dd') -eq '2026-11-30')
$threw = $false
try { New-CadencePlan -Start 2026-12-01 -Offsets 0, 2 -Channels email | Out-Null } catch { $threw = $true }
Check 'channel count mismatch rejected' $threw
$threw = $false
try { New-CadencePlan -Start 2026-12-01 -Offsets 3, 1 | Out-Null } catch { $threw = $true }
Check 'backwards offsets rejected' $threw
if ($script:fail) { exit 1 }
