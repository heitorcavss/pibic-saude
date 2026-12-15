# servidor_spike (SPIKE, descartável)

Experimento curto pedido pelo ADR
`docs/adr/2026-11-27-hospedagem-e-framework-do-servidor-dart.md` (Proposto).
Responde: um servidor **Dart Frog** que usa o `fila_core` roda no **Render
grátis** via Docker? E consegue validar o token de login do Supabase?

Fica só na branch `spike/dart-frog-render` e **não entra na main**. O que
importa é o resultado, que vai para o ADR.

## Rotas
| Rota | Para quê |
|---|---|
| `GET /` | Saúde; acordar o Render e medir o tempo de resposta |
| `GET /fila/demo` | Prova que o `fila_core` roda no servidor (pacientes fictícios) |
| `GET /eu` | Valida `Authorization: Bearer <token do Supabase>` pela chave pública (JWKS) |

## Rodar localmente
Dentro desta pasta:

```
dart pub get
dart pub global run dart_frog_cli:dart_frog dev
```

`GET /eu` precisa da variável de ambiente `SUPABASE_URL` (a URL do projeto,
nunca no código). Só dados fictícios.

## Docker (como o Render faz)
Dentro de `app/`: `docker build -f servidor_spike/Dockerfile .`

No Render: runtime Docker, plano free, região Virgínia, `rootDir` = `app`,
`dockerfilePath` = `servidor_spike/Dockerfile`, `dockerContext` = `.`.
