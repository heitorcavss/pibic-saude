---
title: "Requisitos do aplicativo de fila digital"
---

::: nota
**Situação:** versão inicial, ainda não validada com a unidade. A base é o projeto oficial, o levantamento bibliográfico e a visita à unidade. O que a observação não mostrou foi tratado como **premissa** (seção Premissas). O primeiro conjunto de funções, o check-in digital, é o mais detalhado; os demais serão refinados quando as etapas de desenvolvimento se aproximarem.
:::

## Quem usa o aplicativo

| Papel | Descrição |
|-------------------------|---------------------------------------------------------------------------|
| Paciente | Usa o app para entrar na fila e acompanhá-la. |
| Recepção | Recebe o paciente no guichê e faz o cadastro. |
| Profissional da triagem | Classifica o risco na sala de triagem. A categoria profissional é uma premissa. |
| Profissional de saúde | Atende na consulta (cerca de 3 consultórios na unidade visitada). |
| Equipe da unidade | Quem avança a fila: chama o próximo e confirma cada etapa concluída. Quem exerce esse papel na unidade é desconhecido, porque a visita não mostrou quem opera o painel. |
| Administrador | Configura consultórios e regras da unidade. |

## O que o aplicativo deve fazer

A coluna "Base" indica de onde vem o requisito: **projeto oficial**, **visita** à unidade, **núcleo da fila** (já implementado) ou **hipótese** de trabalho, sem documento da unidade.

### Etapa 1: check-in digital

| Requisito | Base |
|------------------------------------------------------------------------|----------------------------|
| O paciente se identifica no app (cadastro e login) com o mínimo de dados. No protótipo, o cadastro é simples, só com dados fictícios, ou o acesso é anônimo, com um código de atendimento. O login com gov.br é uma recomendação para um aplicativo funcional, mas dependeria de o IFG solicitar a credencial. | Projeto oficial; visita: no guichê a unidade pede nome ou nascimento, ou documento, e o que o paciente sente |
| O paciente faz o check-in ao chegar à unidade. | Projeto oficial |
| O check-in coloca o paciente na fila, na etapa "aguardando triagem". | Núcleo da fila; visita |
| O paciente pode informar uma condição que dá prioridade legal: idoso, gestante, lactante, pessoa com criança de colo, pessoa com deficiência, pessoa com transtorno do espectro autista, obeso, pessoa com mobilidade reduzida e doador de sangue (este por último), conforme a Lei 10.048/2000. Entre os idosos, os de 80 anos ou mais têm preferência especial, exceto em caso de emergência (Estatuto da Pessoa Idosa). A unidade lista só algumas (idosos, criança de colo, pessoa com deficiência e gestante), e a visita não mostrou como a prioridade é aplicada. Como ela se combina com o risco clínico é uma premissa. | Visita; legislação; hipótese |
| Após o check-in, o app mostra a confirmação, a etapa em que o paciente está (aguardando triagem ou aguardando consulta) e a posição na fila. | Núcleo da fila; visita |
| A recepção vê quem fez check-in pelo app, além dos pacientes cadastrados no guichê. | Hipótese |
| Na primeira versão a fila é única, e o consultório só aparece na chamada. O check-in não escolhe tipo de atendimento nem sala. | Visita |
| O paciente recebe um código de atendimento anônimo (por exemplo, um número sequencial do dia), usado no lugar do nome para ser chamado. A unidade não usa senha e chama pelo nome na TV, então esta é uma sugestão do app que muda o que a unidade faz hoje. | Visita |
| Deve ser possível validar que o paciente está na unidade (por exemplo, por QR code no local ou geolocalização). | Hipótese |
| A fila tem duas etapas: aguardando triagem e aguardando consulta. O paciente passa à segunda quando sai da triagem. A unidade visitada tem 1 sala de triagem e cerca de 3 consultórios, e a mesma chamada serve às duas etapas. | Visita |

### Etapa 2: monitoramento da fila

| Requisito | Base |
|------------------------------------------------------------------------|----------------------------|
| O paciente vê a própria posição e o tamanho da fila, atualizados sem recarregar a tela. | Núcleo da fila; projeto oficial |
| Deve ser possível chamar o próximo paciente. Quando a chamada é para a consulta, ela informa o consultório. Na unidade, a chamada é por voz e painel, mas não foi visto quem opera o painel (recepção, triagem ou médico). No app, quem chama é a equipe da unidade. | Núcleo da fila; visita |
| A equipe da unidade vê a fila completa, na ordem definida pela regra ativa. | Hipótese |
| O paciente pode desistir da fila. O núcleo da fila ainda não tem essa operação. | Pendência do núcleo |
| O app mostra uma estimativa de espera em faixa (por exemplo, 20 a 30 min), e não em número exato, calculada por etapa. A unidade não informa o tempo restante hoje. Os valores iniciais usam a ordem de grandeza da visita, com faixa larga por causa da amostra pequena: espera até a triagem de 2 a pelo menos 10 min; triagem de 3 a 8 min; espera entre triagem e consulta de 3 a 14 min em três casos e pelo menos 36 min em dois; consulta de cerca de 6 a mais de 24 min. Depois, a estimativa passa a usar a média real medida pelo app. Não há prazo por cor. | Visita; hipótese |
| O sistema registra o início e o fim de cada etapa, para medir a duração real. Na unidade ninguém registra o fim da consulta: o paciente só vai embora. Como o fim será marcado (pela recepção ou pela chamada seguinte no mesmo consultório) segue a definir. | Visita; hipótese |
| A regra de ordenação é trocável sem mudar a fila, e roda no servidor. | Núcleo da fila |
| O app guarda o nível de risco do paciente depois da triagem, numa escala configurável (padrão: as cinco cores do tipo Manchester). Na unidade o risco é atribuído na triagem e aparece em pulseira colorida. Quem registra o risco no app (triagem ou recepção) segue a definir. | Visita |
| A chamada informa o consultório junto com o código do paciente (por exemplo, "CÓDIGO – CONSULTÓRIO 3"), como a TV da unidade faz com o nome. | Visita |
| Quem não responde a 3 chamadas é marcado como falta. O número de chamadas é configurável, e o intervalo entre elas é desconhecido. O núcleo da fila ainda não tem essa operação. | Visita |

### Etapa 3: notificações automáticas

| Requisito | Base |
|------------------------------------------------------------------------|----------------------------|
| O paciente recebe uma notificação quando estiver perto de ser chamado. | Projeto oficial |
| O paciente recebe uma notificação quando for chamado, com o consultório. Na unidade, a chamada por voz e painel é muito difícil de ouvir fora da sala. | Projeto oficial; visita |
| O paciente pode desativar as notificações. | Hipótese |
| O limite de proximidade (quantas posições antes de avisar) é configurável. | Hipótese |

### Etapa 4: integração e testes

| Requisito | Base |
|------------------------------------------------------------------------|----------------------------|
| O fluxo completo (check-in, monitoramento e notificação) funciona de ponta a ponta. | Projeto oficial |
| Há testes automatizados do núcleo e dos fluxos principais. | Projeto oficial |
| O app é validado em Android. No iPhone, o aviso exige uma conta paga de desenvolvedor Apple, o que teria custo, e por isso a validação fica só no Android. | Projeto oficial; limite assumido |

## Exigências de qualidade

| Exigência | Descrição |
|----------------------|------------------------------------------------------------------------------|
| Dados fictícios | Nenhum dado real de paciente. O protótipo trata só dados fictícios e coleta o mínimo necessário. |
| Exclusão de dados | Deve haver um caminho para excluir os dados do paciente. |
| Segurança | Nenhuma chave ou senha dentro do código; elas ficam em variáveis de ambiente. |
| Custo | O protótipo usa apenas planos gratuitos. |
| Plataformas | O app é feito em Flutter, que permite Android e iOS com um só código. A validação é feita no Android. |
| Facilidade de uso | A interface deve ser simples e acessível, considerando pacientes idosos e com pouca familiaridade tecnológica. O app complementa o painel e a recepção, que continuam existindo para quem não usa o celular. Na visita, a impressão foi de que a maioria do público era idosa e poucos usavam o aparelho. |
| Atualização da fila | Deve ser perceptível em poucos segundos. O número exato segue a definir. |
| Núcleo independente | O núcleo da fila é independente de tela, internet e banco de dados, para poder ser testado isoladamente. |
| Privacidade | Nenhuma tela pública ou de uso coletivo mostra o nome completo do paciente; usa-se o código de atendimento. |

## Premissas

Suposições declaradas que o protótipo usa. Nenhuma foi confirmada pela unidade, porque não há acesso a ela para perguntar.

| Premissa | Base | Como o app se protege |
|---|---|---|
| Escala de risco do tipo Manchester, com cinco cores | Pesquisa; na unidade só se viram verde e amarelo | Escala configurável |
| O prazo máximo por cor não é fixo | Pesquisa: as fontes divergem | Sem prazo por cor na primeira versão |
| A ordem de atendimento combina risco, prioridade legal e chegada; a combinação real é desconhecida | Observação e pesquisa | Regra padrão marcada como hipótese e trocável |
| O profissional da triagem é enfermeiro | Pesquisa: resolução do COFEN | Tratado só como "profissional da triagem" |
| Três chamadas sem resposta marcam falta e a fila anda | Observação; o intervalo entre as chamadas é desconhecido | Número de chamadas configurável |
| A UPA atende só demanda espontânea | Conhecimento da equipe; nenhuma consulta agendada vista | Consulta agendada fora do escopo |

## Pontos ainda em aberto

- **Ordem de atendimento:** na unidade, o risco clínico vem antes da prioridade legal ou é o contrário? Existe um critério oficial para a ordem da triagem e da consulta? Enquanto não houver resposta, o app usa uma regra de trabalho, fácil de trocar: a triagem por ordem de chegada e a consulta por risco, com desempate por chegada.
- **Quem opera o painel e avança a fila** na unidade: recepção, triagem ou médico.
