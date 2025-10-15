# OPS (Acordos de Processo)

## Objetivo
Evitar retrabalho, garantir previsibilidade e manter a linha mestra de desenvolvimento estável.

## Branching
- `main` (estável, protegido, release)
- `develop` (integração)
- `feat/*`, `fix/*`, `chore/*` (curtas, um assunto por PR)

## Commits
Conventional Commits: `feat:`, `fix:`, `chore:`, `refactor:`, `docs:`, `test:`, `perf:`

## Pull Requests
- ≤ 250 linhas por PR quando possível
- Checklist obrigatório (ver [/checklists/pr-checklist.md](checklists/pr-checklist.md))
- CI deve passar (lint, testes, build)
- PRs que alterem arquitetura/segurança/esquema **devem** referenciar ADR/RFC

## CI/CD
- Lint e testes em todo PR
- Release por tag (SemVer) + atualização de CHANGELOG

## Observabilidade
- Logs estruturados (JSON) e, opcionalmente, Sentry para erros
- Healthcheck: rota simples no app
- Métricas básicas (latência, taxa de erro, throughput) quando aplicável

## Deploy
- Ambiente alvo: servidor PHP 8.2 + MariaDB
- App Laravel pode rodar via PHP-FPM (Nginx/Apache)
- Fila: driver database; Scheduler: cron `* * * * * php artisan schedule:run`
