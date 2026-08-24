# Instala as skills deste repo no Claude Code.
#
# Cria uma junction em %USERPROFILE%\.claude\skills para cada pasta do repo
# que tenha um SKILL.md. Junction nao pede permissao de administrador, e como
# e um atalho, "git pull" neste repo ja atualiza a skill em uso.
#
# Uso:  .\install.ps1

$ErrorActionPreference = 'Stop'

$repo   = $PSScriptRoot
$skills = Join-Path $env:USERPROFILE '.claude\skills'

New-Item -ItemType Directory -Force -Path $skills | Out-Null

$encontradas = 0

foreach ($dir in Get-ChildItem -LiteralPath $repo -Directory) {
    if (-not (Test-Path -LiteralPath (Join-Path $dir.FullName 'SKILL.md'))) { continue }

    $encontradas++
    $link = Join-Path $skills $dir.Name

    if (Test-Path -LiteralPath $link) {
        Write-Host "= $($dir.Name) - ja instalada em $link"
        continue
    }

    New-Item -ItemType Junction -Path $link -Target $dir.FullName | Out-Null
    Write-Host "+ $($dir.Name) - instalada em $link"
}

if ($encontradas -eq 0) {
    Write-Host "Nenhuma pasta com SKILL.md encontrada em $repo"
    exit 1
}

Write-Host ""
Write-Host "Pronto. Se a skill nao aparecer na hora, reinicie o Claude Code."
