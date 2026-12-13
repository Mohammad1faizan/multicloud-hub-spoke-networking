<#
.SYNOPSIS
    Validates cross-cloud DNS resolution and TCP connectivity to private endpoints.
#>
param(
    [Parameter(Mandatory = $true)]
    [string[]]$Targets,
    [int]$Port = 443
)

foreach ($target in $Targets) {
    $result = Test-NetConnection -ComputerName $target -Port $Port -WarningAction SilentlyContinue
    [PSCustomObject]@{
        Target       = $target
        Port         = $Port
        TcpSucceeded = $result.TcpTestSucceeded
        RemoteIP     = $result.RemoteAddress
    }
}
