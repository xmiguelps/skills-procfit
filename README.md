# skills-procfit

Minhas skills pessoais do Claude Code, para usar em qualquer repositório e em qualquer máquina.

Repositório: <https://github.com/xmiguelps/skills-procfit>

| Skill | Para que serve |
|---|---|
| [`apontamentos`](apontamentos/SKILL.md) | Escreve o texto do apontamento de horas de cada dia trabalhado, em linguagem que gestão e RH entendem |

## Instalar em uma máquina nova

```powershell
cd "$env:USERPROFILE\Documents"
git clone https://github.com/xmiguelps/skills-procfit.git
& ".\skills-procfit\install.ps1"
```

A pasta em que o repo fica não importa: o `install.ps1` sempre trabalha a partir do diretório dele mesmo.

As skills passam a valer em **qualquer** repositório, e são invocadas pelo nome da pasta:

```
/apontamentos 21/7h30 Bugs do grid
```

O `install.ps1` não copia arquivo nenhum: ele cria uma junction de cada pasta de skill dentro de `%USERPROFILE%\.claude\skills`. Ou seja, o arquivo que vale é sempre o do repo.

## Atualizar

```powershell
git -C "<a pasta do repo nesta máquina>" pull
```

Como as skills são atalhos para as pastas do repo, o `pull` já atualiza o que o Claude Code lê — não precisa reinstalar. Skill **nova** no repo precisa de um `install.ps1` de novo, para criar a junction dela.

## Adicionar uma skill nova

Uma pasta por skill, com um `SKILL.md` dentro, e no topo do arquivo o cabeçalho:

```markdown
---
name: nome-da-skill
description: Use quando ... (só as condições que disparam a skill, não o passo a passo dela)
---
```

Depois `install.ps1`, commit e push.
