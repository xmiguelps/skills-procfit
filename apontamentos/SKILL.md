---
name: apontamentos
description: Use quando o usuário precisar apontar horas — pedir "um apontamento" de uma tarefa, apontar o trabalho da sessão, lançar horas no sistema, ou passar uma lista de dias/horas/tarefa (ex.: "21/7h30 Bugs do grid", "dia 11, 4 horas| dia 12, 8 horas"), inclusive por print da tela do sistema de apontamento. Também quando pedir para refazer, encurtar ou destecnicizar um apontamento já escrito.
---

# Apontamentos

Um apontamento é a prestação de contas do tempo de trabalho para quem **não é da área**: gestão, RH, cliente. Quem lê decide se o tempo valeu a pena — e não vai entender nome de arquivo, de framework ou de componente.

Então cada apontamento responde, em português corrente: **qual era o problema, como foi resolvido, o que ficou pronto e como se sabe que funciona.**

Escreva sempre em português do Brasil.

## 1. Ler o parâmetro

O usuário passa dias, tempo e (às vezes) o nome da tarefa. Aceite o formato como ele vier:

| O que ele escreve | Como ler |
|---|---|
| `21/7h30 Bugs do grid` | dia 21, 7h30, tarefa "Bugs do grid" |
| várias linhas, uma por tarefa | um apontamento por linha |
| `dia 11, 4 horas \| dia 12, 8 horas` | **mesma** tarefa em 2 dias → 2 apontamentos, com conteúdo diferente em cada |
| `20/1h` (sem nome de tarefa) | o nome sai do trabalho da sessão |
| print da tela do sistema | leia data, tempo, nome e ID da tarefa da imagem |
| nada, só "faz meu apontamento" | pergunte os dias e o tempo antes de escrever |

**Mês:** dia sem mês é do mês corrente; se o dia for maior que hoje, é do mês anterior.

**Tempo:** repita exatamente como ele escreveu (`7h30`, `4h`, `1h30`). Não converta para decimal.

## 2. Descobrir o que foi feito naquele dia

Em cascata, parando no primeiro que der lastro:

1. **O contexto desta conversa** — é a fonte principal, inclusive o resumo de sessão compactada.
2. **Os commits daquele dia**, quando a conversa não cobre o dia todo ou quando a mesma tarefa se espalha por vários dias. O horário dos commits divide o trabalho entre os dias com precisão:
   ```bash
   git log --author="$(git config user.email)" --since="2026-08-21 00:00" \
           --until="2026-08-22 00:00" --stat --pretty="%h %ad %s" --date=iso
   ```
   Vale rodar em cada repo que o dia tocou. Muitas sessões terminam sem commit nenhum — nesse caso siga para o passo seguinte.
3. **As sessões daquele dia**, se o usuário autorizar: os transcripts ficam em `~/.claude/projects/<pasta-do-projeto>/*.jsonl`, um registro JSON por linha, com `timestamp` e o texto das mensagens.
4. **Pergunte.** Um dia sem lastro rende pergunta, nunca invenção.

## 3. Contrato de saída

Um bloco por dia, direto no chat, separados por `---` quando houver mais de um:

```
## Apontamento — DD/MM, 7h30

**Nome da tarefa**

P1  por que a tarefa existia — o problema, em linguagem de negócio
P2  como foi feito — método, ordem, cuidado tomado
P3  o que ficou pronto
P4  como se sabe que funciona — números palpáveis
P5  o que ficou pendente ou foi encaminhado (só se houver)
```

- **3 a 5 parágrafos, 250 a 400 palavras** por apontamento.
- **Cada parágrafo é uma linha lógica de markdown comum.** Sem bloco de código, sem quebra manual de linha no meio da frase: quem copia cola direto no campo do sistema, e quebra manual viaja junto.
- O texto do apontamento é **texto puro**: sem negrito, sem lista, sem título, sem emoji dentro dele.
- Com acentos. Dentro do texto use **hífen simples** no lugar de travessão e aspas retas no lugar de curvas — campo de sistema legado troca caractere especial por `?`. O cabeçalho não é copiado, então nele o travessão pode ficar.
- Se o campo do sistema tiver limite de caracteres, o usuário avisa: encurte mantendo P1, P3 e P4.

## 4. Falar a língua de quem lê

Nomear **tela, módulo, sistema e empresa** é bom e desejável: "a tela de cadastro de clientes", "o sistema de vendas". O que fica fora é nome de arquivo, classe, função, framework, versão de pacote e comando.

| Em vez de | Escreva |
|---|---|
| endpoint, rota da API | o endereço que o sistema consulta |
| multi-tenant por subdomínio | a empresa é identificada pelo endereço do site que a pessoa acessa |
| refatorar o componente | reorganizar a tela por dentro, sem mudar o que a pessoa vê |
| suíte de testes unitários | os testes automáticos (com o número: "subiram de 120 para 138") |
| token, JWT, autenticação | a credencial que prova quem a pessoa é |
| deploy, pipeline | a publicação da versão nova |
| design system, biblioteca de componentes | as peças visuais que todas as telas reaproveitam |
| falha silenciosa | uma falha que não avisa: a tela diz que deu certo e o dado sai errado |
| leitor de tela, acessibilidade | o leitor de tela, o programa que lê a tela em voz alta para quem não vê |

Frases que funcionam bem: "o trabalho deste dia foi...", "antes de mexer em qualquer código, ...", "essa parte é a que evita o problema mais perigoso: ...", "a verificação foi feita em quatro níveis".

## 5. Honestidade

O apontamento vai para a gestão, então ele sustenta o que afirma.

- Número só entra se você viu o número.
- Dia que rendeu pouco vira apontamento de 3 parágrafos, não texto inflado.
- Dias diferentes da mesma tarefa recebem a fatia real de cada dia. Parágrafo reaproveitado entre dias é enchimento, e quem lê percebe.

## Exemplo completo (referência de forma e tom)

Exemplo fictício: ele fixa a forma do texto, não o conteúdo. Os números dele são inventados — em apontamento de verdade, número só entra se você viu o número.

Entrada: `19/7h30 Endereço duplicado no cadastro de clientes`

Saída:

## Apontamento — 19/08, 7h30

**Endereço duplicado no cadastro de clientes**

A tela de cadastro de clientes pedia o endereço duas vezes, uma no cadastro da empresa e outra na ficha de entrega, e nada garantia que os dois ficassem iguais. Na prática, quem atendia corrigia um e esquecia o outro, e a entrega saía para o endereço antigo. O trabalho deste dia foi fazer com que passe a existir um endereço só, aproveitado pelas duas partes da tela, sem que ninguém perca o que já estava cadastrado.

Antes de mexer em qualquer código, levantei quantos clientes já estão com os dois endereços diferentes, porque disso dependia a decisão de qual dos dois vale. Foram 148 casos, e em quase todos o endereço da ficha de entrega era o mais recente - então ele virou a origem única, e o do cadastro passou a apenas mostrar o mesmo dado. Dividi o trabalho em três etapas pequenas, cada uma conferida antes da seguinte: primeiro o acerto dos dados que já existem, depois a tela, e só no fim a retirada do campo repetido.

A tela agora tem um endereço único, com a ficha de entrega mostrando o mesmo dado em vez de pedir de novo. Os clientes com divergência foram acertados automaticamente, e os 12 casos em que os dois endereços eram plausíveis ficaram marcados para conferência humana, numa lista que o atendimento resolve aos poucos - preferi deixar essa decisão com quem conhece o cliente a escolher por conta própria.

A conferência foi feita em três níveis. Os testes automáticos subiram de 120 para 138 e continuaram todos passando; refiz o cadastro de um cliente de teste do começo ao fim, para ver a tela funcionando de verdade e não apenas o teste dizendo que sim; e comparei a base antes e depois, confirmando que nenhum endereço foi perdido no acerto. Ficou pendente o mesmo ajuste na importação por planilha, que também grava endereço, e isso já está registrado para a próxima etapa.

## Erros comuns

| Erro | O que acontece de verdade |
|---|---|
| Entregar o texto dentro de bloco de código com quebras a cada 70 caracteres | a cópia leva as quebras para dentro do campo do sistema, e o texto chega picado |
| Repetir o mesmo parágrafo em dias diferentes da mesma tarefa | quem lê percebe o enchimento e desconfia do resto |
| Listar arquivos, classes e componentes tocados | o leitor não entende, e não é isso que ele quer saber |
| Contar o processo interno do trabalho ("criei o plano, executei a fase 2") | vale a entrega, não o ritual |
| Inventar número de teste, prazo ou porcentagem | derruba a confiança em todo o apontamento |

## Antes de entregar, confira

- Um bloco por dia, com dia e tempo no cabeçalho e o nome da tarefa em seguida.
- 3 a 5 parágrafos, cada um numa linha só, sem bloco de código.
- Zero nome de arquivo, classe, framework ou comando no texto.
- Todo número presente é número que você viu.
- Dias diferentes contam trabalhos diferentes.
