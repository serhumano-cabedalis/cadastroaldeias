# ARCHITECTURE

## Stack
- **Laravel 11** (PHP 8.2)
- **MariaDB 10.11+** (InnoDB, utf8mb4, UTC)
- **Filament Admin 3** (painel administrativo)
- **Spout** para XLSX streaming; CSV nativo
- **Jobs (database driver)**; **Scheduler** via cron
- **reCAPTCHA v3** em endpoints públicos
- **Tailwind CSS** no front público (Blade)

## Fluxos principais
### Cadastro Público
1. Validação front + backend; reCAPTCHA v3.
2. Transação: aloca **número sequencial sem lacunas** via tabela `sequences` (`SELECT ... FOR UPDATE`).
3. Persiste `cadastros` com campos normalizados (pt-BR uppercase, email lowercase) e consentimento versionado.
4. Auditoria: evento `created`.
5. Resposta mostra **Nº do cadastro**.

### Administração
- Autenticação por **Magic Link** (passwordless); 2FA TOTP opcional para admins.
- RBAC (Spatie): papéis `admin`, `editor`, `guardiao`.
- CRUDs: **Cadastros** e catálogos **Núcleos, Aldeias, Funções, Específicas**.
- Auditoria granular com JSON diff (mascarar PII quando necessário).

### Exportações >100k
- Solicitação cria registro `exports` (status `pending`).
- Job assíncrono pagina e escreve **CSV/XLSX streaming** (Spout) em `storage/app/exports`.
- Gera **link assinado** com expiração; limpeza via scheduler.
- Auditoria: `exported` com filtros e contagem de linhas.

## Banco de Dados (resumo)
- `sequences(name PK, current BIGINT)` – controla numeração (1..999999).
- `cadastros` – dados do aldeeiro com `numero` (UNIQUE), normalizações, FKs.
- Catálogos: `nucleos`, `aldeias`, `funcoes`, `especificas` (com `ativo`, `slug`, `ordem`).
- Tabelas de junção para multi-seleção (ex.: `cadastro_aldeia`, `cadastro_funcao`, etc.).
- `audit_logs` – rastreabilidade (actor, action, entity, diff, ip, ua, request_id).
- `rate_limits` – sliding window por rota.
- `exports` – controle de geração/links.

## UX/UI
- Mobile-first; componentes com estados de loading/erro/sucesso; hierarquia visual e espaçamento consistente.
- Ícones (Heroicons/Phosphor), foco visível (A11y), mensagens de erro claras.
- Página pública com **Política de Privacidade** e consentimento versionado.

## Dependências externas
- SMTP/SES para e-mail de Magic Link
- Sem Redis (fila e rate-limit em banco)
