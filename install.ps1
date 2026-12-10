# Instala a skill briefing-de-agente no Claude Code (Windows / PowerShell).
# Uso: .\install.ps1            -> instala para o seu usuário ($HOME\.claude\skills)
#      .\install.ps1 -Projeto   -> instala só no projeto atual (.\.claude\skills)
param([switch]$Projeto)

$Origem = $PSScriptRoot
if ($Projeto) {
    $Destino = Join-Path (Get-Location) ".claude\skills\briefing-de-agente"
} else {
    $Destino = Join-Path $HOME ".claude\skills\briefing-de-agente"
}

New-Item -ItemType Directory -Force -Path (Join-Path $Destino "references") | Out-Null
# Copia só o que a skill precisa (sem .git, docs, evals)
Copy-Item (Join-Path $Origem "SKILL.md") $Destino -Force
Copy-Item (Join-Path $Origem "references\*.md") (Join-Path $Destino "references") -Force

Write-Host "Skill instalada em: $Destino"
Write-Host "Reabra o Claude Code para ela aparecer."
