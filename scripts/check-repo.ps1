[CmdletBinding()]
param()

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $PSScriptRoot
$failed = $false

function Write-CheckResult {
    param(
        [Parameter(Mandatory)]
        [ValidateSet('PASS', 'FAIL', 'SKIP', 'NOT RUN')]
        [string]$Status,

        [Parameter(Mandatory)]
        [string]$Name,

        [string]$Detail
    )

    if ($Status -eq 'FAIL') {
        $script:failed = $true
    }

    $suffix = if ($Detail) { " - $Detail" } else { '' }
    Write-Output "[$Status] $Name$suffix"
}

Push-Location -LiteralPath $repoRoot
try {
    $null = & git rev-parse --is-inside-work-tree 2>&1
    if ($LASTEXITCODE -ne 0) {
        Write-CheckResult -Status 'FAIL' -Name 'Git repository' -Detail 'Kein Git-Repository gefunden.'
        exit 1
    }

    $diffCheck = @(& git diff --check 2>&1)
    if ($LASTEXITCODE -eq 0) {
        Write-CheckResult -Status 'PASS' -Name 'git diff --check'
    }
    else {
        Write-CheckResult -Status 'FAIL' -Name 'git diff --check' -Detail ($diffCheck -join ' | ')
    }

    $requiredFiles = @(
        'AGENTS.md',
        '.ai/README.md',
        '.ai/PROJECTS.md',
        '.ai/CURRENT.md',
        '.ai/WORKFLOW.md',
        '.ai/CHECKS.md',
        '.ai/OPEN_QUESTIONS.md',
        '.ai/LESSONS.md',
        '.ai/decisions/README.md',
        '.ai/decisions/0000-template.md',
        '.ai/decisions/0001-subprojects.md',
        '.ai/templates/SUBPROJECT.md',
        '.ai/templates/TASK.md',
        '.github/copilot-instructions.md',
        'energy/AGENTS.md',
        'energy/readme.md',
        'homeassistant/AGENTS.md',
        'homeassistant/readme.md',
        'immich/AGENTS.md',
        'immich/readme.md',
        'mediaserver/AGENTS.md',
        'mediaserver/readme.md',
        'platform/AGENTS.md',
        'platform/README.md',
        'unifi/AGENTS.md',
        'unifi/readme.md',
        'scripts/README.md',
        'scripts/check-repo.ps1'
    )

    $repositoryFiles = @(
        & git ls-files
        & git ls-files --others --exclude-standard
    ) | ForEach-Object { $_.Replace('\', '/') }

    $missingOrWrongCase = @(
        $requiredFiles | Where-Object { $repositoryFiles -cnotcontains $_ }
    )

    if ($missingOrWrongCase.Count -eq 0) {
        Write-CheckResult -Status 'PASS' -Name 'Required files and casing'
    }
    else {
        Write-CheckResult -Status 'FAIL' -Name 'Required files and casing' -Detail ("Fehlt oder falsches Casing: " + ($missingOrWrongCase -join ', '))
    }

    $markdownFiles = Get-ChildItem -LiteralPath $repoRoot -Recurse -File -Filter '*.md' |
        Where-Object {
            $relative = $_.FullName.Substring($repoRoot.Length).TrimStart('\', '/').Replace('\', '/')
            -not (
                $relative.StartsWith('.git/') -or
                $relative.StartsWith('.agents/') -or
                $relative.StartsWith('cert/')
            )
        }

    $brokenLinks = [System.Collections.Generic.List[string]]::new()
    foreach ($markdownFile in $markdownFiles) {
        $content = Get-Content -LiteralPath $markdownFile.FullName -Raw
        foreach ($match in [regex]::Matches($content, '\[[^\]]+\]\(([^)]+)\)')) {
            $target = $match.Groups[1].Value.Trim().Trim('<', '>')
            if ($target -match '^(https?://|mailto:|#)') {
                continue
            }

            $pathPart = ($target -split '#', 2)[0]
            if (-not $pathPart) {
                continue
            }

            $pathPart = [Uri]::UnescapeDataString($pathPart)
            if ([IO.Path]::IsPathRooted($pathPart)) {
                $resolved = Join-Path $repoRoot $pathPart.TrimStart('/', '\')
            }
            else {
                $resolved = Join-Path $markdownFile.DirectoryName $pathPart
            }

            if (-not (Test-Path -LiteralPath $resolved)) {
                $relativeSource = $markdownFile.FullName.Substring($repoRoot.Length).TrimStart('\', '/')
                $brokenLinks.Add("$relativeSource -> $target")
            }
        }
    }

    if ($brokenLinks.Count -eq 0) {
        Write-CheckResult -Status 'PASS' -Name 'Local Markdown links'
    }
    else {
        Write-CheckResult -Status 'FAIL' -Name 'Local Markdown links' -Detail ($brokenLinks -join ' | ')
    }

    $rootAgentBytes = (Get-Item -LiteralPath (Join-Path $repoRoot 'AGENTS.md')).Length
    $localAgentFiles = Get-ChildItem -LiteralPath $repoRoot -Recurse -File -Filter 'AGENTS.md' |
        Where-Object { $_.FullName -ne (Join-Path $repoRoot 'AGENTS.md') }
    $oversizedChains = @(
        $localAgentFiles | Where-Object {
            ($rootAgentBytes + $_.Length) -gt 32768
        }
    )

    if ($oversizedChains.Count -eq 0) {
        Write-CheckResult -Status 'PASS' -Name 'AGENTS.md chain size' -Detail 'Alle Root-plus-lokalen Ketten liegen unter 32768 Bytes.'
    }
    else {
        Write-CheckResult -Status 'FAIL' -Name 'AGENTS.md chain size' -Detail (($oversizedChains.FullName) -join ', ')
    }

    $null = & git check-ignore --quiet -- 'unifi/output/example.json'
    if ($LASTEXITCODE -eq 0) {
        Write-CheckResult -Status 'PASS' -Name 'UniFi output ignore'
    }
    else {
        Write-CheckResult -Status 'FAIL' -Name 'UniFi output ignore' -Detail 'unifi/output/ ist nicht wirksam ignoriert.'
    }

    $sensitivePattern = '(^|/)(\.env($|\.)|[^/]*(secret|credential)[^/]*\.(env|ya?ml)$|cert/|[^/]+\.(pem|key|p12|pfx)$)'
    $trackedSensitiveFiles = @(
        (& git ls-files) |
            Where-Object {
                $_ -match $sensitivePattern -and
                $_ -notmatch '\.example$'
            }
    )

    if ($trackedSensitiveFiles.Count -eq 0) {
        Write-CheckResult -Status 'PASS' -Name 'Tracked secret-like filenames'
    }
    else {
        Write-CheckResult -Status 'FAIL' -Name 'Tracked secret-like filenames' -Detail ($trackedSensitiveFiles -join ', ')
    }
}
finally {
    Pop-Location
}

if ($failed) {
    exit 1
}

exit 0
