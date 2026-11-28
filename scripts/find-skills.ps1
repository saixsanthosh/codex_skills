[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Query,
    [string]$Category,
    [string]$IndexPath
)

$ErrorActionPreference = 'Stop'
if ([string]::IsNullOrWhiteSpace($IndexPath)) {
    $scriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
    $IndexPath = Join-Path (Split-Path -Parent $scriptDirectory) 'SKILL_INDEX.md'
}
$resolvedIndex = (Resolve-Path -LiteralPath $IndexPath).Path
$lines = Get-Content -LiteralPath $resolvedIndex
$results = foreach ($line in $lines) {
    if ($line -notmatch '^\|') { continue }
    $columns = @($line.Trim('|').Split('|') | ForEach-Object { $_.Trim() })
    if ($columns.Count -lt 6 -or $columns[0] -eq 'Skill' -or $columns[0] -match '^-+$') { continue }

    $row = [pscustomobject]@{
        Skill = $columns[0]
        Category = $columns[1]
        Source = $columns[2]
        License = $columns[3]
        Status = $columns[4]
        LibraryCopy = $columns[5]
    }

    if ($Category -and $row.Category -ne $Category) { continue }
    $searchText = @($row.Skill, $row.Category, $row.Source, $row.Status) -join ' '
    if ($searchText -notmatch [regex]::Escape($Query)) { continue }
    $row
}

if ($results) {
    $results | Sort-Object Category, Skill | ForEach-Object {
        '{0} | {1} | {2} | {3} | {4}' -f $_.Skill, $_.Category, $_.Status, $_.License, $_.LibraryCopy
    }
} else {
    "No indexed skill matched query '$Query'."
}
