# CadencePlan

PowerShell module. Plan the dates of an outbound sales sequence in business days: give it a start date, the business-day offsets of each touch and a channel per touch, and it returns the calendar date and weekday of every step. Weekends are never used and you can list holidays to skip too. It does not send anything.

Part of the [OneGTMLab](https://www.onegtmlab.dev) free GTM tools. Background on the idea: [sales engagement platform](https://www.onegtmlab.dev/glossary/sales-engagement-platform).

## Install

```
Install-Module CadencePlan
```

## Use

-Offsets are business days after the start (0 is the start day) and must not go backwards; -Channels must match them; -Skip takes holiday dates. A start on a weekend moves to Monday.

```
$ pwsh -NoProfile -Command "Import-Module ./CadencePlan/CadencePlan.psd1; New-CadencePlan -Start 2026-12-23 -Offsets 0,2,5,9 -Channels email,linkedin,email,call -Skip 2026-12-25 | Format-Table -AutoSize"

Step Offset Date       Weekday   Channel
---- ------ ----       -------   -------
   1      0 2026-12-23 Wednesday email
   2      2 2026-12-28 Monday    linkedin
   3      5 2026-12-31 Thursday  email
   4      9 2027-01-06 Wednesday call
```

## Test

```
pwsh -NoProfile -File tests/Test-CadencePlan.ps1
```

Offline, no network calls, no dependencies beyond the language runtime. MIT licensed.
