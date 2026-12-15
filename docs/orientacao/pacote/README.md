# Pacote de documentos para as orientadoras

Cópia, no repositório, do que foi publicado no Drive (pasta "Projeto do
aplicativo"). O Drive é onde as orientadoras leem; aqui ficam os arquivos e as
fontes para regenerar.

| Pasta | Conteúdo |
|---|---|
| `1-leitura/` | Requisitos do aplicativo, arquitetura/fluxo/estados e decisões de tecnologia, em PDF, em linguagem acessível, mais as imagens dos diagramas. Subpasta "Documentação" no Drive. |
| `2-tecnica/` | LEIA-ME técnico. No Drive, a subpasta "Material técnico" também tem `fila_core.zip` (gerado de `app/fila_core`) e os diagramas originais (`docs/modelagem`). |
| `fontes/` | Markdown e CSS dos PDFs. |

Estado: retrato de 15/12/2026. Os requisitos e os estados do paciente são
provisórios. Os documentos seguem as regras de redação do
`../registro-de-decisoes.md` (sem datas de projeto, sem jargão do repositório,
sem presumir uso real).

## Como regenerar os PDFs

Cada `fontes/*.md` vira um PDF com Pandoc e um navegador sem tela:

1. `pandoc fontes/01-requisitos.md -s --embed-resources -c fontes/style.css -f markdown+fenced_divs -o 01.html --metadata lang=pt-BR`
2. Imprima `01.html` em PDF (A4, margens de 16 mm) com Chromium ou Playwright.

Os diagramas das imagens vêm dos blocos Mermaid de `docs/modelagem`, com
rótulos simplificados para leitura. O fluxo do check-in à notificação foi
redesenhado em três partes (A, B e C) para caber na página; os passos são os
mesmos.
