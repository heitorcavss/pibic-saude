---
title: "Arquitetura, fluxo e estados do paciente"
---

::: nota
**Situação:** a arquitetura e o fluxo de dados vêm de decisões de tecnologia já aprovadas e são estáveis. Os estados do paciente são **provisórios**: vêm de uma tarde de observação em uma unidade e ainda não foram validados com ela. Só entra nos desenhos o que está decidido; o que ainda é dúvida está listado no fim.
:::

## 1. Componentes: as peças e quem fala com quem

O app fala direto com o Supabase para login, leitura e atualização em tempo real, sempre sob as regras de acesso. O servidor Dart não guarda a fila na memória: a cada pedido, ele lê os pacientes que esperam, calcula a ordem e grava.

![](img/componentes-leitura-tb-c.png){width=13cm}

| Peça | Papel |
|---|---|
| App móvel (Flutter) | O que o paciente e a equipe da unidade usam. |
| Servidor Dart | Aplica as regras da fila: confere quem está pedindo, calcula a ordem e grava o resultado. O app o chama para entrar na fila e para chamar o próximo. |
| Supabase | Reúne o login (Auth), o banco de dados com regras de acesso, o tempo real (Realtime) e a função de aviso (Edge Function). |
| Função de aviso (Edge Function) | Pequeno programa que roda na nuvem do Supabase, só quando acionado, e pede ao FCM o envio da notificação. |
| FCM (Google) | Entrega a notificação ao celular, inclusive com o app fechado. |

## 2. Fluxo de dados: do check-in à notificação

O desenho segue um dado pelas peças acima, em três caminhos. A cor mostra quem age: paciente (verde), equipe (roxo) e sistema (cinza).

::: {.keep}
**A. Entrar na fila**

![](img/fluxo-A-c.png){width=14.4cm}
:::

::: {.keep}
**B. Andar a fila**

![](img/fluxo-B-c.png){width=11.2cm}
:::

::: {.keep}
**C. Avisar o paciente**

![](img/fluxo-C-c.png){width=9.5cm}
:::

Termos do desenho:

- **Servidor confere** (passos 2 e 5): o servidor Dart confere quem está pedindo (o login do Supabase), aplica a regra da fila e só então grava. Só deixa o paciente entrar na fila e só deixa a equipe avançá-la.
- **Tempo real:** o Supabase avisa os aparelhos conectados quando a fila muda, sem o app precisar perguntar.
- **Webhook** (passo 7): aviso automático do banco a outro programa quando algo acontece.
- **Edge Function** (passo 8, "função de aviso"): pequeno programa na nuvem do Supabase, em TypeScript, que guarda a chave do FCM fora do app.
- **FCM:** serviço do Google que entrega a notificação, mesmo com o app fechado.

::: {.pb}
:::

## 3. Estados do paciente (provisório)

O paciente passa por cinco estados, os mesmos que vive na unidade, com ou sem o app. A mesma chamada, por voz e TV, serve às duas etapas.

![](img/estados-do-paciente-leitura-c.png){width=7.8cm}

O estado do paciente fica num registro único, e há uma fila por etapa, montada a partir dos pacientes que esperam em cada uma. Passar de etapa é mudar o estado no registro. O risco é atribuído ao fim da triagem, em pulseira colorida, e a falta é marcada após 3 chamadas sem resposta.

## O que os desenhos não mostram

Nada abaixo está decidido, por isso nada foi desenhado:

- **Onde o servidor Dart é hospedado e com qual framework.** Está a definir pela equipe; há uma proposta ainda não aceita.
- **Quem avança a fila na unidade.** A visita não mostrou quem opera o painel, por isso o desenho diz "equipe da unidade".
- **A ordem de cada fila.** O critério real de atendimento não foi confirmado, então o diagrama de estados não diz "por chegada" nem "por risco".
- **A escala de risco** e quem registra o risco no app.
- **O que acontece depois da falta**: se é definitiva e se a fila anda sem o paciente voltar à posição.
- **Como o início e o fim de cada etapa são registrados.** A unidade não registra o fim da consulta.
- **O que significa "perto de ser chamado"** (quantas posições antes de avisar) e quem faz essa conferência.
- Estimativa de tempo de espera, desistência da fila, código de atendimento, validação de presença na unidade e o aviso no iPhone.
