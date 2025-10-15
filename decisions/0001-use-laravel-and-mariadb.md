# ADR-0001: Adotar Laravel 11 + MariaDB + Filament

Status: accepted
Data: 2025-10-15

## Contexto
Servidor existente é PHP 8.2 com MariaDB. Precisamos de CRUDs rápidos, RBAC sólido e exportação em alto volume.

## Decisão
- Backend: **Laravel 11**
- Banco: **MariaDB 10.11+**
- Admin UI: **Filament 3**
- Exportações: **Spout** (XLSX streaming) e CSV nativo
- Fila: **database driver**; Scheduler: cron
- reCAPTCHA v3 para endpoints públicos

## Consequências
- Produtividade alta no admin; baixo custo operacional
- Sem dependência de Redis para fila/rate-limit
- Stack alinhada ao ambiente atual

## Alternativas consideradas
- Next.js + Node: exigiria ambiente adicional
- Redis para fila: não necessário no momento
