[CmdletBinding()]
param(
    [string]$SkillsPath = (Join-Path $env:USERPROFILE '.agents/skills')
)

$ErrorActionPreference = 'Stop'
$SkillsPath = [IO.Path]::GetFullPath($SkillsPath)
$lockPath = Join-Path (Split-Path $SkillsPath -Parent) '.skill-lock.json'
$dirs = @(Get-ChildItem -LiteralPath $SkillsPath -Directory)
$missingSkill = [System.Collections.Generic.List[string]]::new()
$invalidFrontmatter = [System.Collections.Generic.List[string]]::new()
$notInLock = [System.Collections.Generic.List[string]]::new()
$lockWithoutDirectory = [System.Collections.Generic.List[string]]::new()
$lockNames = @()

if (Test-Path -LiteralPath $lockPath) {
    $lock = Get-Content -LiteralPath $lockPath -Raw | ConvertFrom-Json
    $lockNames = @($lock.skills.PSObject.Properties.Name)
}

foreach ($dir in $dirs) {
    $skillFile = Join-Path $dir.FullName 'SKILL.md'
    if (-not (Test-Path -LiteralPath $skillFile)) {
        $missingSkill.Add($dir.Name)
        continue
    }
    $raw = Get-Content -LiteralPath $skillFile -Raw
    $frontmatter = [regex]::Match($raw, '(?s)\A---\r?\n(.*?)\r?\n---(?:\r?\n|$)')
    if (-not $frontmatter.Success) {
        $invalidFrontmatter.Add($dir.Name)
        continue
    }
    $nameLine = [regex]::Match($frontmatter.Groups[1].Value, '(?m)^name:\s*(.+)$')
    $descriptionLine = [regex]::Match($frontmatter.Groups[1].Value, '(?m)^description:\s*(.+)$')
    if (-not $nameLine.Success -or -not $descriptionLine.Success -or [string]::IsNullOrWhiteSpace($descriptionLine.Groups[1].Value)) {
        $invalidFrontmatter.Add($dir.Name)
    }
    if ($lockNames -notcontains $dir.Name) {
        $notInLock.Add($dir.Name)
    }
}

foreach ($name in $lockNames) {
    if (-not (Test-Path -LiteralPath (Join-Path $SkillsPath $name))) {
        $lockWithoutDirectory.Add($name)
    }
}

$result = [ordered]@{
    skillsPath = $SkillsPath
    lockPath = $lockPath
    discoveredDirectories = $dirs.Count
    lockEntries = $lockNames.Count
    missingSkillMd = @($missingSkill)
    invalidFrontmatter = @($invalidFrontmatter)
    notInLock = @($notInLock)
    lockWithoutDirectory = @($lockWithoutDirectory)
    passed = ($missingSkill.Count -eq 0 -and $invalidFrontmatter.Count -eq 0 -and $notInLock.Count -eq 0 -and $lockWithoutDirectory.Count -eq 0)
}
$result | ConvertTo-Json -Depth 5
