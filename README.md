# Sistema de Cadastro – Aldeias de Vida (PHP + MariaDB)

**Fonte única de verdade (SSOT)** para o projeto. Este repositório contém código e documentação normativa
(ADRs, RFCs, guias e checklists).

- **Stack**: Laravel 11 • MariaDB 10.11+ • Filament Admin • Spout (XLSX streaming) • Jobs (database) • reCAPTCHA v3
- **Front-end**: Blade + Tailwind CSS • Mobile-first • Acessibilidade básica (ARIA, foco visível, contraste)
- **Governança**: RBAC (Spatie), auditoria, LGPD (consentimento versionado), rate-limit via DB
- **Exportações**: CSV/XLSX >100k (jobs assíncronos) com link assinado e expiração

## Rodar rapidamente (dev)
1. Configure `.env` (DB MariaDB, SMTP/SES/SMTP local, reCAPTCHA secret/site key).
2. `composer install`
3. `php artisan key:generate`
4. `php artisan migrate --seed`
5. `php artisan serve`
6. (Opcional) `php artisan queue:work` e `php artisan schedule:work`

## Documentação
- [/ARCHITECTURE.md](ARCHITECTURE.md) – arquitetura macro e fluxos críticos
- [/SECURITY.md](SECURITY.md) – política de segurança, headers, CSRF, segredos
- [/LGPD.md](LGPD.md) – consentimento, retenção, direitos do titular (export/eliminação)
- [/OPS.md](OPS.md) – acordos de processo (branching, PR, CI, releases)
- [/docs/index.md](docs/index.md) – mapa completo da documentação
- ADRs em [/decisions](decisions), RFCs em [/rfcs](rfcs), playbooks em [/runbooks](runbooks)

## Suporte
- Incidentes: ver [/runbooks/incident-response.md](runbooks/incident-response.md)
- Exportações: ver [/runbooks/exports-jobs.md](runbooks/exports-jobs.md)
