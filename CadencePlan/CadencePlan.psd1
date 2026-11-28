@{
RootModule = 'CadencePlan.psm1'
ModuleVersion = '1.0.0'
GUID = 'b4d2e7a1-8c35-4e0f-a6d9-17f3c5e98b24'
Author = 'OneGTMLab'
CompanyName = 'OneGTMLab'
Copyright = '(c) 2026 OneGTMLab. MIT licensed.'
Description = 'Plan the dates of an outbound sales sequence in business days: weekends and the holidays you list are skipped, each touch gets a channel. Offline and deterministic.'
PowerShellVersion = '5.1'
FunctionsToExport = 'New-CadencePlan', 'Get-NextBusinessDay'
CmdletsToExport = @()
VariablesToExport = '*'
AliasesToExport = @()
PrivateData = @{
    PSData = @{
        Tags = 'cadence', 'sequence', 'outbound', 'sales-engagement', 'gtm', 'onegtmlab'
        LicenseUri = 'https://github.com/jaizendra-netizen/sequence-cadence-planner-powershell/blob/main/LICENSE'
        ProjectUri = 'https://www.onegtmlab.dev/glossary/sales-engagement-platform'
        ReleaseNotes = 'First release.'
    }
}
}
