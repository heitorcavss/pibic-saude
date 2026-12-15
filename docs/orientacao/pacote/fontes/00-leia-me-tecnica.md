---
title: "Material técnico: núcleo da fila, diagramas e decisões"
---

::: nota
**Situação:** retrato do repositório do projeto na versão 190c29a. O código é um pacote Dart puro, sem Flutter, rede ou banco. O servidor Dart, o esquema do banco, as telas e as notificações ainda não existem.
:::

## Conteúdo

| Pasta | O que há |
|---|---|
| codigo/fila_core.zip | Pacote `fila_core`: mecanismo da fila (`Fila`), contrato de ordem (`RegraOrdenacao`) e duas regras (`RegraOrdemDeChegada` e `RegraPrioridadeLegal`, esta provisória). Inclui 25 testes e o README do pacote. |
| diagramas | Componentes, fluxo do check-in à notificação e estados do paciente. Os arquivos .mmd são o texto-fonte em Mermaid, editável; os .png são a imagem. |

## Como rodar o código

É preciso ter o Dart instalado (versão 3.14 ou superior). Depois de descompactar o arquivo, dentro da pasta `fila_core`:

1. `dart pub get` baixa as dependências.
2. `dart analyze` faz a análise estática.
3. `dart test` roda os 25 testes (18 da fila e 7 da regra de prioridade legal).

Nenhum arquivo de ambiente, chave ou dado real faz parte do pacote: os testes usam apenas pacientes fictícios.

## Estado do núcleo

Já existem: entrar na fila, chamar o próximo, consultar posição e tamanho, e a regra de ordem como peça trocável. A ordem é calculada na hora, e não mantida na lista.

Ainda não existem: a regra por risco, a mudança de etapa, a falta, a desistência, a estimativa de espera e o registro de início e fim das etapas. A regra de prioridade legal é hipótese, não confirmada pela unidade.
