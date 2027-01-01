param(
    [Parameter(Mandatory=$false)]
    [string]$TargetPath = "."
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot

Write-Host "Instalando engenharia-segura-repo em: $TargetPath"
New-Item -ItemType Directory -Force -Path "$TargetPath\.claude\skills" | Out-Null
New-Item -ItemType Directory -Force -Path "$TargetPath\prompts" | Out-Null
New-Item -ItemType Directory -Force -Path "$TargetPath\templates" | Out-Null
New-Item -ItemType Directory -Force -Path "$TargetPath\checklists" | Out-Null

Copy-Item -Recurse -Force "$RepoRoot\.claude\skills\seguranca-e-fundamentos" "$TargetPath\.claude\skills\"
Copy-Item -Force "$RepoRoot\CLAUDE.md" "$TargetPath\CLAUDE.md"
Copy-Item -Force "$RepoRoot\AGENTS.md" "$TargetPath\AGENTS.md"
Copy-Item -Recurse -Force "$RepoRoot\prompts\*" "$TargetPath\prompts\"
Copy-Item -Recurse -Force "$RepoRoot\templates\*" "$TargetPath\templates\"
Copy-Item -Recurse -Force "$RepoRoot\checklists\*" "$TargetPath\checklists\"

Write-Host "Concluido! Claude Code e agentes compativeis com AGENTS.md ja podem usar a skill."
