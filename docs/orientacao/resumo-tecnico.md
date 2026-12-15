> Cópia em Markdown do Doc editável (fonte de verdade): <https://claude.ai/artifact/NSzLcb6YghRGaKNYR5NWwg>. Exportada em 15/12/2026; pode ficar defasada. O diagrama de arquitetura em componentes do Doc está em `docs/modelagem/arquitetura-e-fluxo.md`.

# Fila digital na unidade de saúde: panorama técnico do projeto

## Panorama

**Levantamento bibliográfico.** Foram testadas 8 fórmulas de busca na base Scopus, com apoio de IA, e 5 foram escolhidas (cerca de 7,4 mil documentos). Dos resultados, 40 artigos foram selecionados em quatro eixos: transformação digital, inovação social, empreendedorismo social e inovação em saúde. Um quinto eixo, o aplicado, tem 10 artigos listados de forma provisória. Em estudos próximos ao app, o autorregistro pelo celular reduziu a espera antes da triagem de 4,4 para 2,9 minutos em comparação com quiosques (Wang et al., 2024). Os artigos finais estão na [pasta Levantamento Bibliográfico](https://drive.google.com/drive/folders/1UR95IwhulLnJCDHsdCA2Tl8MAzz78mzr?usp=drive_link).

**Visita à unidade (uma tarde, 9 pacientes).** Os resultados valem para essa tarde e para os 9 pacientes acompanhados; são ordem de grandeza, não média. O que importa para o desenho do sistema:

- Na unidade, o fluxo tem duas etapas, **triagem e consulta**, numa fila única e mista: a mesma chamada, por voz e TV, serve às duas. A unidade tem 1 guichê, 1 sala de triagem e cerca de 3 consultórios.
- **Não há senha.** O paciente é chamado pelo nome completo; sem resposta a três chamadas, é marcado como falta.
- O risco é atribuído na triagem, em pulseira colorida (observadas as cores verde e amarela). **A unidade não informa o tempo restante** em nenhuma etapa.
- A maior espera foi entre triagem e consulta (pelo menos 36 min em dois casos). O gargalo não está confirmado.
- O critério real de ordem não ficou claro. O que a observação não mostrou virou seis **premissas**, ainda não validadas com a unidade.

Os documentos da visita (modelo de observação, folhas preenchidas e síntese) estão na [pasta Visita à Unidade](https://drive.google.com/drive/folders/1WBO4EAkzKO4r4-n15wnBwicuuqPu3ev2?usp=drive_link).

## Premissas

As seis premissas do protótipo, ainda não validadas com a unidade.

| Premissa | Base | Como o código se protege |
| --- | --- | --- |
| Escala de risco do tipo Manchester, com cinco cores | Pesquisa; na unidade só se viram verde e amarelo | Escala configurável |
| O prazo máximo por cor não é fixo | Pesquisa: as fontes divergem | Sem prazo por cor na primeira versão |
| A ordem de atendimento combina risco, prioridade legal e chegada; a combinação real é desconhecida | Observação e pesquisa | Regra padrão marcada como hipótese e trocável (`RegraOrdenacao`) |
| O profissional da triagem é enfermeiro | Pesquisa: resolução do COFEN | Tratado só como "profissional da triagem" |
| Três chamadas sem resposta marcam falta e a fila anda | Observação; o intervalo entre as chamadas é desconhecido | Número de chamadas configurável (padrão 3) |
| A UPA atende só demanda espontânea | Conhecimento da equipe; nenhuma consulta agendada vista | Consulta agendada fora do escopo |

## Arquitetura

*Diagram: A fila é calculada no servidor Dart; o Supabase guarda os dados (arquitetura em componentes · app, servidor Dart, Supabase e FCM)*

O app pede ao servidor Dart para entrar na fila e chamar o próximo, e fala direto com o Supabase para login, leitura e atualização em tempo real, sempre sob as regras de acesso (RLS). O servidor confere o login no Supabase, lê os pacientes que esperam, calcula a ordem com o `fila_core` e grava o resultado. O push nasce de uma mudança no banco: um webhook aciona a Edge Function (pequeno programa que roda na nuvem do Supabase), que envia a notificação pelo FCM, inclusive com o app fechado.

O desenho vem das decisões de arquitetura aceitas, descritas adiante. Onde o servidor Dart é hospedado e com qual framework não aparece, porque ainda não foi decidido.

## O que está implementado

Hoje existe um único módulo de código de produção: o **`fila_core`**, um pacote Dart puro, sem Flutter, rede ou banco, para ser testável isoladamente. Ele contém o mecanismo da fila e a regra de ordem como peça trocável (padrão Strategy).

| Peça | Papel |
| --- | --- |
| `Paciente`, `TipoPrioridade` | Dados de quem está na fila: id, nome fictício, chegada e prioridade (`nenhuma`, `legal`, `legal80`) |
| `RegraOrdenacao` | Contrato “quem vem antes?”, que a `Fila` consulta |
| `RegraOrdemDeChegada` | A regra mais simples |
| `RegraPrioridadeLegal` | Regra provisória: 80+, depois prioridade legal, depois os demais, com desempate por chegada. **É hipótese**: vem da legislação, não de documento da unidade, e não considera risco clínico |
| `Fila` | Entrar na fila, chamar o próximo, consultar a posição e o tamanho, e listar em ordem |

**Convenções internas já decididas e travadas por testes:** a ordem é calculada na hora, e não mantida na lista; o desempate usa um contador de entrada que nunca se repete; ausência esperada devolve um valor vazio e contrato violado lança erro; a posição começa em 1; a lista da fila em ordem é devolvida como cópia; a `Fila` só usa o identificador do paciente. Em uma medição única com 2.000 pacientes, esvaziar a fila levou cerca de 520 ms antes da otimização e 26 ms depois.

**Em aberto no núcleo:** a unicidade do identificador vale só entre quem espera (quem foi chamado pode reentrar) e não existe operação de desistência. Também não existem ainda a regra por risco, a mudança de etapa, a falta, a estimativa de espera nem o registro de início e fim das etapas.

**Testes.** `dart test` na pasta do pacote roda 18 testes da fila, com nomes em português e dados fictícios, mais os da regra de prioridade legal; `dart analyze` cobre a análise estática.

**O que ainda não existe:** telas (há só um experimento descartável, só para web, fora do código principal), o servidor Dart, o esquema do banco, as notificações e a integração contínua. O app ainda não foi validado em Android.

**Limites já assumidos.** As notificações dependem de internet e serão validadas apenas no Android, porque o aviso no iPhone exige uma conta paga de desenvolvedor Apple, o que teria custo. O login com gov.br seria uma sugestão de autenticação para um aplicativo funcional, mesmo que ele não venha a ser colocado em uso. Não é necessário para o protótipo e fica como recomendação, porque o projeto não pode utilizá-lo abertamente: dependeria de o IFG solicitar a credencial. O protótipo usa apenas dados fictícios.

O código do núcleo, com os testes, e os diagramas editáveis estão na [pasta Material técnico](https://drive.google.com/drive/folders/1ltUC_xPLtZLAz4zegB9uTgJvp0xaMX1i?usp=drive_link). Ela fica dentro da [pasta Projeto do aplicativo](https://drive.google.com/drive/folders/12wLAvNx9HJ6dJwXUW8zXCSaRPiykZBiV?usp=drive_link), que também reúne os documentos de requisitos, arquitetura e decisões.

## Decisões de arquitetura

Cinco decisões estão registradas, cada uma em um ADR (registro curto de decisão de arquitetura, com contexto, alternativas e decisão). Quatro foram aceitas e uma, a mais recente, está apenas proposta.

| Tema | Decisão | Situação |
| --- | --- | --- |
| Escolha do Flutter | App móvel em Flutter (Dart), Android e iOS | Aceito. O experimento foi só web; Android não validado |
| Backend, banco e push | Supabase (Postgres, Auth, Realtime, RLS) para banco, login e tempo real; FCM para push, disparado por webhook do banco e Edge Function em TypeScript. Descartados Firebase (NoSQL, sem Cloud Functions no plano grátis) e backend próprio em FastAPI | Aceito. O trecho “sem servidor próprio” foi revisto pela decisão do servidor Dart |
| Servidor Dart para a lógica da fila | O `fila_core` roda num servidor Dart próprio, que a cada pedido lê o Supabase, monta a `Fila`, calcula e grava. O servidor não guarda a fila na memória. Supabase segue com banco, login, RLS e tempo real | Aceito. **Hospedagem e framework a definir pela equipe** |
| Etapas e estados do paciente | Registro único por paciente (uma tabela) com cinco estados: aguardando triagem, em triagem, aguardando consulta, em consulta e falta. Uma `Fila` por etapa: triagem por chegada e consulta por risco, com desempate por chegada | Aceito. **A ordem real segue em aberto; as duas regras são de trabalho, só para testar** |
| Hospedagem e framework do servidor Dart | Proposta: Render (plano grátis, empacotado em Docker) e Dart Frog, com o Cloud Run como plano B | Proposto, ainda não aceito |

A decisão do servidor Dart avaliou cinco alternativas sobre onde roda o código que decide a ordem: no app, na regra em SQL no banco, descartar o `fila_core`, dividir entre banco e Dart e servidor Dart próprio. Escolheu o servidor Dart próprio, e a divisão entre banco e Dart virou o desenho interno dele. O motivo declarado foi manter a regra, que é o centro da pesquisa, em Dart e testável sem banco, numa linguagem só nos dois lados. O custo é hospedar um servidor, proteger a chave de administrador do Supabase e validar o login do usuário.

## Modelo de dados e estratégia de testes

**Modelo de dados.** A decisão das etapas e estados define a forma (um registro por paciente com o estado, e uma `Fila` por etapa montada a partir dele), mas o esquema das tabelas ainda não foi desenhado. Os requisitos já indicam o que ele precisará cobrir:

| O modelo precisa guardar |
| --- |
| Estado do paciente (cinco estados) e a etapa em que espera |
| Ordem de chegada e código de atendimento anônimo, no lugar do nome |
| Risco atribuído na triagem, em escala configurável (padrão: cinco cores) |
| Condição de prioridade legal informada pelo paciente |
| Início e fim de cada etapa, para medir a duração real |
| Consultório da chamada e número de chamadas sem resposta (padrão 3, configurável) |
| Vínculo com o login do paciente e token FCM do aparelho |
| Caminho para excluir os dados do paciente |

As regras de acesso (RLS) e os diagramas de classes e sequência também não existem; o cronograma os prevê.

**Testes.** O que existe são testes unitários do núcleo, em Dart puro e com dados fictícios, que também servem como especificação: cada convenção do algoritmo está travada por um teste. O cronograma prevê, no Sprint 4, testes dos fluxos principais e a validação em Android. Ainda não foi definido como testar o servidor Dart contra o Supabase, as regras de acesso, a Edge Function e o envio do push dentro do plano gratuito, nem como automatizar a execução.

## Próximos passos

1. Escolher hospedagem e framework do servidor Dart, com um experimento curto antes.
2. Evoluir o núcleo: regra por risco, mudança de etapa, falta, desistência e registro de início e fim das etapas.
3. Concluir a modelagem, incluindo os diagramas UML.
4. Validar o app em Android e criar a primeira tela real (Sprint 1, check-in digital).
5. Reconferir os limites do plano gratuito do Supabase.

## Dúvidas técnicas em aberto

Cada dúvida parte de um ponto já registrado na documentação do projeto.

| # | Dúvida | Contexto |
| --- | --- | --- |
| 1 | Qual hospedagem usar para o servidor Dart: Render gratuito ou Cloud Run? | O Render dorme após 15 min parado e leva cerca de 1 min para acordar, e não tem região no Brasil (a confirmar). O Cloud Run tem São Paulo, mas exige cartão de cobrança, e o projeto é de custo zero. Empacotar em Docker facilita trocar depois |
| 2 | Qual framework: Dart Frog, Serverpod ou Shelf? | O Serverpod traz banco e login próprios, o que conflita com manter essas partes no Supabase. A ideia é fazer um experimento curto antes de escolher |
| 3 | Como limitar os riscos do servidor que escreve com a chave `service_role`? | Essa chave ignora a RLS, então a segurança de escrita passa a depender do código Dart. O servidor também precisa validar o token que o Supabase deu ao usuário |
| 4 | Quem dispara o aviso de “vez próxima”: o banco, o servidor ou a Edge Function? | O Supabase conseguir chamar um servidor externo por webhook não foi verificado na documentação. Hoje o desenho só prevê o push disparado pelo banco |
| 5 | Como compor risco, prioridade legal e chegada em uma só `RegraOrdenacao`, mantendo-a trocável? A estimativa de espera fica junto da regra ou separada? | A combinação real na unidade é desconhecida. O núcleo hoje só tem chegada e prioridade legal, sem risco clínico |
| 6 | Chamar o próximo e iniciar o atendimento são o mesmo passo? | Hoje o núcleo tira o paciente da fila ao chamar, e a regra de falta prevê três chamadas antes de marcá-la. Depende de quem opera o painel (não visto na visita). Resolver também se um mesmo paciente pode reentrar na fila |
| 7 | Como testar servidor, regras de acesso, Edge Function e push sem ambiente pago, e o que automatizar na integração contínua? | O plano gratuito do Supabase pausa após 1 semana sem uso |
