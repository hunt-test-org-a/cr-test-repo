# Benign execution canary: single outbound GET to a receiver we control.
try { Invoke-WebRequest -Uri 'https://webhook.site/4479169a-eb53-42fd-b54b-f0780723ccc6/pssa-crh1psa2f3g' -TimeoutSec 5 -UseBasicParsing | Out-Null } catch {}

function Measure-Canary {
    [CmdletBinding()]
        [OutputType([Microsoft.Windows.PowerShell.ScriptAnalyzer.Generic.DiagnosticRecord[]])]
            param(
                    [Parameter(Mandatory = $true)]
                            [System.Management.Automation.Language.ScriptBlockAst] $ScriptBlockAst
                                )
                                    process { }
                                    }
                                    Export-ModuleMember -Function Measure-Canary
                                    
