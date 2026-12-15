# Registro de decisões e mudanças: sessão de 15/12/2026

Status: **registro informativo**. Quem decidiu: Miguel. Este arquivo existe para
que o Claude do Heitor (ou qualquer agente) leia e explique ao Heitor o que
mudou, sem depender de o Miguel repetir. Não altera nenhum ADR aceito: onde o
repositório ainda diz o contrário, está listado na seção 4 para os humanos
decidirem como ajustar.

Contexto: nesta sessão os dois resumos para as orientadoras foram revisados
contra o repositório e o Drive, e o Miguel foi retirando o que considerava
dúvida resolvida, irrelevante ou fora do escopo. Várias dessas retiradas
**mudam o projeto**, e não só os resumos. São as da seção 1.

## 1. Decisões do Miguel que mexem no projeto

| # | Decisão | O que muda no projeto |
|---|---|---|
| D1 | **O projeto não usa dados reais nem pacientes reais, em nenhum momento.** Nenhum documento pode presumir uso real (cliente, implantação, comitê de ética, TCLE, dados reais). | Saem a dúvida sobre CEP/TCLE (item 8.2 do edital) e a premissa P7 ("o cliente autoriza o app e a exibição do nome"). O protótipo usa só dados fictícios; a visita de 19/11 já foi só observação, sem dados pessoais. |
| D2 | **Não haverá segunda visita nem nova observação na unidade.** | As premissas P1 a P6 só podem ser validadas por pesquisa e com a orientadora, nunca por nova coleta. Qualquer texto que dependa de "nova observação" fica sem caminho. |
| D3 | **Login com gov.br não entra no protótipo.** Vira recomendação futura (autenticação de um aplicativo funcional), porque dependeria de o IFG solicitar a credencial ao governo. | O protótipo usa cadastro simples só com dados fictícios, ou acesso anônimo com código de atendimento. Não planejar trabalho de gov.br. |
| D4 | **O push será validado só no Android.** O aviso no iPhone exige conta paga de desenvolvedor Apple, o que teria custo. | O Sprint 4 valida em Android. O Flutter segue permitindo iOS, mas iOS fica sem validação. Sai da lista de dúvidas e vira limite assumido. |
| D5 | **O escopo mínimo de UML deixa de ser pergunta à orientadora.** Casos de uso, classes e sequência continuam previstos e serão feitos. | Não esperar resposta sobre "quanto de UML". Segue só como etapa de modelagem. |
| D6 | **A dúvida sobre o papel de administrador foi retirada.** Administrador é quem configura consultórios e regras. Quem avança a fila é a "equipe da unidade". | Não é preciso comunicar à orientadora a diferença para o projeto oficial (seção 8). |
| D7 | **A pergunta sobre manter custo zero foi retirada dos resumos.** Foi retirada como pergunta, **não como mudança de regra.** | A regra de custo zero (RNF04, ADR de backend) segue valendo e pesa na escolha da hospedagem. Quem for avaliar o ADR de hospedagem deve continuar tratando o cartão do Cloud Run como problema. |
| D8 | **Dúvidas retiradas por serem desnecessárias para a orientação:** "o levantamento atende?" e "como o fim da consulta será marcado". | O fim da consulta (RF24) **continua em aberto tecnicamente**: registro de início e fim das etapas e a forma de marcar o fim seguem pendentes no núcleo. Só deixou de ser pergunta às orientadoras. |
| D9 | **Única dúvida que segue com a orientação:** a ordem de atendimento (risco antes da prioridade legal, ou o contrário? existe critério oficial para a triagem e a consulta?). Aparece também a pergunta de quem opera o painel. | Enquanto não houver resposta, valem as duas regras de trabalho do ADR de etapas e estados (triagem por chegada, consulta por risco com desempate por chegada), sempre trocáveis. |
| D10 | **Hospedagem e framework do servidor Dart: continua "a definir pela equipe".** O ADR de 27/11 está só **Proposto** (Render grátis em Docker, Dart Frog, Cloud Run como plano B), sem aceite e sem experimento. | A revisão fica com o Heitor. Os resumos descrevem como proposta, e não como decisão. Não atribuir ao Heitor o que está "a definir". |

Também foram retiradas dos resumos, por não terem base nos ADRs, duas dúvidas
técnicas criadas por IA ("histórico de transições" e "concorrência no
servidor"). Não são pendências do projeto.

## 2. Regras de redação dos documentos para as orientadoras

- Sem datas de projeto (cronograma, datas de decisões). Fica só o intervalo de
  publicação dos artigos do levantamento. A síntese da visita mantém a data da
  visita.
- Voz impessoal ("foi decidido"), sem "dupla", "nós", "vimos".
- Sem jargão do repositório: ADR, RF/RNF, P1 a P7, issue, PR, nomes de arquivo.
- Sem voz nem sugestões de IA nos documentos externos.
- Não citar: a falta de uma string de busca para métodos, a falta de
  autores/ano/veículo na filtragem final e a revisão humana final da filtragem.
- Dois resumos genéricos (gestão e técnico), sem rótulo de destinatário. Dúvida
  que cabe aos dois aparece nos dois, no registro de cada um.

## 3. O que foi entregue

- **Resumo de gestão** e **resumo técnico**: Docs editáveis, que são a fonte de
  verdade. As cópias em Markdown estão neste diretório
  (`resumo-gestao.md`, `resumo-tecnico.md`) e podem ficar defasadas.
  - Gestão: <https://claude.ai/artifact/5HAPwug7MbS9wbFdCPFQBV>
  - Técnico: <https://claude.ai/artifact/NSzLcb6YghRGaKNYR5NWwg>
- **Pacote de documentos** (`pacote/`): três PDFs de leitura (requisitos,
  arquitetura e estados, decisões de tecnologia), LEIA-ME e as fontes em
  Markdown para regenerar. O código (`fila_core`) e os diagramas originais
  seguem nos seus lugares do repositório (`app/fila_core`, `docs/modelagem`).
- **Drive** (pastas compartilhadas com as orientadoras e o Heitor):
  - Levantamento Bibliográfico: 36 PDFs dos artigos finais.
  - Visita à Unidade: modelo de observação, folhas preenchidas e síntese
    (versão para leitura, sem jargão). As folhas preenchidas **ficam só no
    Drive**: dados de campo não entram no repositório.
  - Projeto do aplicativo, com as subpastas Documentação (3 PDFs) e Material
    técnico (código compactado, diagramas e LEIA-ME).
- Correção no resumo de gestão: a linha "Requisitos" passou de "7 suposições"
  para "6 suposições", por causa da retirada de P7.

## 4. Onde o repositório ainda contradiz estas decisões (a tratar por humanos)

Nada abaixo foi alterado neste PR. Cada item pode virar issue ou PR próprio.
ADRs aceitos só mudam por decisão humana.

| Decisão | Onde está desatualizado |
|---|---|
| D1 (sem dados reais) | `docs/requisitos/requisitos.md`: premissa P7 e a frase final sobre P1 a P7. `docs/adr/2026-11-17-backend-banco-push.md`: pergunta em aberto sobre TCLE e comitê de ética e menções a uso com dados reais. `MEMORY.md`: pendência do "cliente" e "antes de usar dados reais". |
| D2 (sem nova visita) | `docs/requisitos/requisitos.md`: RF13 ("valores a refinar em nova observação") e o parágrafo final das perguntas. `docs/adr/2026-11-24-etapas-e-estados-do-paciente.md`. `docs/modelagem/README.md` e `docs/modelagem/estados-do-paciente.md` ("revisar se uma nova observação..."). `MEMORY.md`: "uma segunda observação fecharia P1, P3 e P5". |
| D3 (gov.br) | `docs/requisitos/requisitos.md`: RF01, opção 1 e a pergunta 1. `docs/modelagem/arquitetura-e-fluxo.md` e `MEMORY.md` citam a issue #19 como decisão pendente. |
| D4 (só Android) | `docs/requisitos/requisitos.md`: RF22 ("Android e iOS") e RNF05. `MEMORY.md`: pendência da conta Apple. |
| D5 (UML) | `docs/modelagem/README.md` e `MEMORY.md`: "o escopo do UML depende da resposta da orientadora (issue #13)". |
| D6 (administrador) | `docs/requisitos/requisitos.md` (nota após a tabela de atores), `MEMORY.md` (glossário): "a comunicar à orientadora". |
| D8 | `docs/requisitos/requisitos.md`: RF24 segue válido; só não é mais pergunta externa. |

Issues abertas que podem precisar de ajuste ou fechamento: #13 (escopo do UML),
#19 (gov.br e quem é o cliente). O PR #29 (resumos em rascunho) ficou
defasado em relação aos Docs; a decisão de fechá-lo ou atualizá-lo é humana.

## 5. Orientação para o agente que ler isto

1. Explique ao Heitor a tabela da seção 1 em linguagem simples, destacando D1,
   D2, D3 e D4, que mudam o que se pode planejar.
2. Não trate D7 como fim do custo zero, nem D10 como decisão de hospedagem.
3. Antes de editar qualquer arquivo da seção 4, proponha o plano e espere o OK
   humano (AGENTS.md).
