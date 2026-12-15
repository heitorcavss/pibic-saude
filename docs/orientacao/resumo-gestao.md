> Cópia em Markdown do Doc editável (fonte de verdade): <https://claude.ai/artifact/5HAPwug7MbS9wbFdCPFQBV>. Exportada em 15/12/2026; pode ficar defasada.

# Panorama do projeto

## Levantamento bibliográfico

O levantamento reuniu 40 artigos científicos em quatro eixos: transformação digital, inovação social, empreendedorismo social e inovação em saúde. Ele fundamenta o projeto e foi feito em quatro passos, com apoio de inteligência artificial (IA) e com decisões tomadas em cada etapa.

1. **Busca exploratória.** Seis buscas no Google Acadêmico resultaram em 12 artigos de base e num primeiro relatório.
2. **Vocabulário.** Um conjunto de 47 textos dos quatro temas foi lido com apoio de IA. Foi decidido quais manter e foi revisada a lista de termos extraídos. O resultado foram quatro listas de termos, uma por tema.
3. **Buscas na base Scopus.** Com esses termos, a IA ajudou a escrever 8 fórmulas de busca, executou-as e os resultados foram revisados. Cinco foram escolhidas e juntas somam cerca de 7,4 mil documentos. Duas foram descartadas (uma delas por repetir outra) e uma ficou como complemento.
4. **Seleção final.** De cada busca dos quatro eixos temáticos foram escolhidos os 10 artigos mais aderentes ao tema, entre os 50 primeiros resultados. Um quinto eixo, o aplicado, tem 10 artigos listados de forma provisória. Os critérios foram: publicados entre 2020 e 2026, em português ou inglês, em formato de artigo, revisão, trabalho de congresso ou capítulo, e com ligação direta com o tema. Dos 40 artigos, 36 já estão em PDF na pasta do projeto, e os 4 restantes aguardam acesso das editoras. Os artigos finais estão na [pasta Levantamento Bibliográfico](https://drive.google.com/drive/folders/1UR95IwhulLnJCDHsdCA2Tl8MAzz78mzr?usp=drive_link).

| Eixo | Documentos encontrados | Artigos selecionados |
| --- | --- | --- |
| Transformação digital | 3.676 | 10 |
| Inovação social | 386 | 10 |
| Empreendedorismo social | 383 | 10 |
| Inovação em saúde | 839 | 10 |
| Saúde digital na atenção primária (lado aplicado) | 2.114 | 10 listados, textos a obter |

**O que a literatura oferece ao projeto**

- **Conceitos.** Transformação digital não é só comprar tecnologia: depende de governança e de decisões da organização (Ricciardi et al., 2019), e difere de simplesmente digitalizar um processo (Iyamu et al., 2021).
- **Empreendedorismo social em saúde.** Revisões mostram como iniciativas de valor social podem melhorar saúde e bem-estar (Roy et al., 2014; Godinho et al., 2023).
- **Riscos de implantação.** Inovações em serviços de saúde dependem de evidência de resultado, parcerias, pessoas que a defendam e do contexto (Barnett et al., 2011).
- **Evidência próxima do app.** Em três pronto-atendimentos de Xangai, 7.330 de 8.532 pacientes usaram o autorregistro pelo celular, e a espera antes da triagem caiu de 4,4 para 2,9 minutos em comparação com quiosques (Wang et al., 2024). Em dois hospitais da Tailândia, um sistema móvel de acompanhamento reduziu as perguntas dos pacientes à equipe em 83,3% (Vorakulpipat et al., 2019).

## O que a visita mostrou

À tarde, foram observadas, por cerca de 1 h 20 min, a recepção e a área externa de uma UPA (unidade de pronto atendimento, de urgência), sem conversar com a equipe e sem coletar dados pessoais. A unidade tem 1 guichê, 1 sala de triagem e cerca de 3 consultórios. **Os resultados valem para essa tarde e para 9 pacientes acompanhados; são ordem de grandeza, não média.**

1. **O atendimento tem duas etapas.** O paciente passa pelo guichê (cadastro na hora, em 2 a 3 minutos), pela triagem, onde recebe uma pulseira colorida de risco (observadas as cores verde e amarela), e depois pela consulta. A mesma chamada serve às duas etapas.
2. **A espera é longa e desigual.** A espera mais longa ficou entre a triagem e a consulta, com dois pacientes de pulseira verde esperando pelo menos 36 minutos.
3. **Ninguém informa quanto falta.** Não há senha. O paciente é chamado pelo nome completo e pelo consultório, por voz e TV. O nome fica exposto e, fora da sala, a chamada quase não se ouve. Sem resposta a três chamadas, o paciente é marcado como falta.
4. **A ordem de atendimento não ficou clara.** Houve preferência ligada ao risco e a impressão de que se considera “um pouco de tudo”: risco, prioridade legal e chegada.

| Etapa | Tempo observado |
| --- | --- |
| Espera até a triagem | 2 a pelo menos 10 min |
| Triagem | 3 a 8 min |
| Espera entre triagem e consulta | 3 a 14 min em três casos; pelo menos 36 min em dois |
| Consulta | cerca de 6 min a mais de 24 min |

Como não há acesso à unidade para perguntar, tudo o que a observação não mostrou virou **premissa**: uma suposição declarada, usada no protótipo e ainda não validada. São seis, listadas na seção Premissas.

Os documentos da visita (modelo de observação, folhas preenchidas e síntese) estão na [pasta Visita à Unidade](https://drive.google.com/drive/folders/1WBO4EAkzKO4r4-n15wnBwicuuqPu3ev2?usp=drive_link).

## Premissas

As seis premissas do protótipo.

| Premissa | Base | Como o app se protege |
| --- | --- | --- |
| Escala de risco do tipo Manchester, com cinco cores | Pesquisa; na unidade só se viram verde e amarelo | Escala configurável |
| O prazo máximo por cor não é fixo | Pesquisa: as fontes divergem | Sem prazo por cor na primeira versão |
| A ordem de atendimento combina risco, prioridade legal e chegada; a combinação real é desconhecida | Observação e pesquisa | Regra padrão marcada como hipótese e trocável |
| O profissional da triagem é enfermeiro | Pesquisa: resolução do COFEN | Tratado só como "profissional da triagem" |
| Três chamadas sem resposta marcam falta e a fila anda | Observação; o intervalo entre as chamadas é desconhecido | Número de chamadas configurável |
| A UPA atende só demanda espontânea | Conhecimento da equipe; nenhuma consulta agendada vista | Consulta agendada fora do escopo |

## Como o app vai funcionar

O app tem três perfis: o **paciente**, que faz o check-in e acompanha a fila; a **equipe da unidade**, que vê a fila, chama o próximo, registra o risco ao fim da triagem e marca a falta; e o **administrador**, que configura consultórios e regras. Quem na unidade exercerá o papel da equipe ainda é desconhecido, porque a visita não mostrou quem opera o painel.

| Situação | Hoje na unidade | Com o app |
| --- | --- | --- |
| Entrar na fila | Cadastro no guichê, em 2 a 3 min, sem senha | Check-in pelo celular ao chegar; o paciente recebe um código de atendimento anônimo |
| Saber onde está | Sem informação | Vê a etapa (aguardando triagem ou consulta) e a posição na fila |
| Saber quanto falta | Ninguém informa | Estimativa em faixa (por exemplo, 20 a 30 min), calculada pela média dos atendimentos anteriores e pelos pacientes à frente |
| Ser chamado | Voz e TV, com nome completo; quase não se ouve fora da sala | Aviso no celular quando a vez estiver próxima e quando for chamado, com o consultório, mesmo com o app fechado |
| Privacidade | O nome completo aparece na TV | Chamada pelo código, sem o nome (sugestão do app, muda o que a unidade faz hoje) |
| Ordem de atendimento | Critério não confirmado | Regra já prevista no projeto original: triagem por ordem de chegada e consulta por risco, com empate por chegada. A ordem real da unidade segue em aberto |

O paciente também poderá informar uma condição que dá prioridade legal, como ser idoso, gestante ou pessoa com deficiência. **Em aberto:** na unidade, o risco clínico vem antes da prioridade legal ou é o contrário? Existe um critério oficial para a ordem da triagem e da consulta? Enquanto não houver resposta, o app usa a regra de trabalho acima, fácil de trocar.

**Limites já assumidos.** O app complementa o painel e a recepção, que continuam existindo para quem não usa celular; na visita, a impressão foi de que a maioria do público era idosa e poucos usavam o aparelho. As notificações dependem de internet e serão validadas apenas no Android, porque o aviso no iPhone exige uma conta paga de desenvolvedor Apple, o que teria custo. O login com gov.br seria uma sugestão de autenticação para um aplicativo funcional, mesmo que ele não venha a ser colocado em uso. Não é necessário para o protótipo e fica como recomendação, porque o projeto não pode utilizá-lo abertamente: dependeria de o IFG solicitar a credencial. O protótipo usa apenas dados fictícios.

## Em que ponto o projeto está

O projeto está na fase de requisitos e modelagem, e parte do código já foi adiantada.

| Etapa | Situação |
| --- | --- |
| Levantamento bibliográfico | Concluído para os quatro eixos temáticos (40 artigos); o eixo aplicado tem 10 artigos provisórios |
| Visita à unidade | Visita feita; síntese pronta |
| Requisitos | Rascunho pronto, com as funções do app, as exigências de qualidade e 6 suposições a validar com a unidade |
| Escolha das tecnologias | Decidida; falta escolher onde ficará o servidor (o computador na internet que calcula a ordem da fila) |
| Modelagem | Arquitetura e fluxo desenhados; estados do paciente propostos (provisórios); diagramas UML formais (desenhos padrão que descrevem o sistema) ainda previstos |
| Núcleo da fila (regras em código) | Adiantado: mecanismo básico da fila pronto e testado. Faltam a regra de ordem por risco, a passagem da triagem para a consulta, a falta, a desistência e a estimativa de espera |
| Telas do app | Não iniciadas |
| Sprints 1 a 4: check-in, monitoramento da fila, notificações, integração e testes | Não iniciados |

As escolhas de tecnologia e a divisão da fila em duas etapas foram registradas em decisões de arquitetura já aprovadas. Falta decidir onde o servidor ficará hospedado.

Os documentos de requisitos, de arquitetura e de decisões de tecnologia estão na [pasta Documentação](https://drive.google.com/drive/folders/14z5DupT6PUYzWZa3RXVeT1l6gL958slz?usp=drive_link).

## Próximos passos

1. Responder à pergunta em aberto sobre a ordem de atendimento e definir a regra de ordem do protótipo e validar as premissas, por pesquisa e com a orientação.
2. Concluir a modelagem, incluindo os diagramas UML.
3. Elaborar o relatório parcial, no modelo que já está na pasta da orientação.
4. Escolher onde o servidor da fila será hospedado.
5. Começar o Sprint 1 (check-in digital).
