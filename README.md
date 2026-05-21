# FeedbackHub — Starter

Esqueleto do hands-on de SAP CAP. Vamos construir juntos um sistema de avaliação de treinamentos.

## Pré-requisitos

```bash
node -v        # >= 20
npm i -g @sap/cds-dk mbt
cf --version   # >= 8
```

## Setup (Bloco 0 — 5 min)

```bash
git clone <https://github.com/jaqueslucas/feedbackhub-starter.git> feedbackhub
cd feedbackhub/feedbackhub-starter
npm install
cds watch
```

Abra <http://localhost:4004>. Já existem dois serviços rodando:

- `/catalog` — leitura pública
- `/admin` — administrativo (sem proteção ainda)

Note que você **não escreveu uma única linha de código** e já tem:

- Schema em memória
- Banco SQLite criado automaticamente
- Seed data carregada dos CSVs
- API OData v4 completa
- UI de testes do CAP em `/$metadata` e nos índices

## Os 6 TODOs do hands-on

| # | Bloco | Arquivo | O que fazer |
|---|---|---|---|
| 1 | Bloco 1 — Modelagem | `db/schema.cds` | Adicionar entidade `Avaliacoes` + composição em `Treinamentos` |
| 2 | Bloco 2 — Handler de validação | `srv/catalog-service.js` | `before CREATE Avaliacoes` validando nota e duplicidade |
| 3 | Bloco 3 — Action + function | `srv/catalog-service.cds` + `.js` | `submitAvaliacao` e `mediaTreinamento` |
| 4 | Bloco 4 — Autorização | `srv/admin-service.cds` | `@(requires: 'admin')` |
| 5 | Bloco 5 — UI Fiori Elements | `app/feedback/` | Gerar UI via `cds add fiori` + annotations `@UI` |
| 6 | Bloco 6 — Deploy BTP | (terminal) | `mbt build` + `cf deploy` |

A cada bloco, o instrutor mostra o trecho na versão completa. Você cola, salva, e o `cds watch` recarrega automaticamente.

## Comandos úteis durante o hands-on

```bash
cds watch                    # serve com hot reload
cds repl                     # REPL interativo do CDS
curl -s http://localhost:4004/catalog/Treinamentos | jq
```

## Quando travar

Solução completa em `../feedbackhub-complete/`. Os arquivos correspondentes têm o código final de cada TODO.
