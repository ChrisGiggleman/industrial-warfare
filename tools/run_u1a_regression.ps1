#requires -Version 7.2
[CmdletBinding(DefaultParameterSetName='Plan')]
param(
    [Parameter(ParameterSetName='Plan')][ValidateSet('All','Pilot','P01')][string]$Selection='Pilot',
    [Parameter(ParameterSetName='Plan')][ValidateSet('All','u1a','production','legacy_entry')][string]$Configuration='All',
    [Parameter(ParameterSetName='Plan')][ValidateRange(0,8)][int]$Wave=0,
    [Parameter(ParameterSetName='Analyze',Mandatory)][string]$EvidenceDirectory,
    [Parameter(ParameterSetName='Analyze')][string]$ArchiveRoot,
    [ValidateSet('Object','Json','Csv')][string]$Format='Object'
)
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'regression/IndustrialWarfareRegression.psm1') -Force
if ($PSCmdlet.ParameterSetName -eq 'Analyze') {
    $items = @(Read-RegressionBundle -Directory $EvidenceDirectory -ArchiveRoot $ArchiveRoot)
} else {
    $items = @(Get-RegressionPlan -Selection $Selection -Configuration $Configuration -Wave $Wave)
}
switch ($Format) {
    Json { ConvertTo-Json -InputObject $items -Depth 8 }
    Csv {
        $items | ForEach-Object {
            $item = $_
            $flat = [ordered]@{}
            foreach ($p in $item.PSObject.Properties) {
                $flat[$p.Name] = if ($p.Value -is [array] -or $p.Name -in 'Plan','SHA256') {
                    ConvertTo-Json -InputObject $p.Value -Compress -Depth 6
                } else { $p.Value }
            }
            [pscustomobject]$flat
        } | ConvertTo-Csv
    }
    Object { $items }
}
