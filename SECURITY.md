# SECURITY

## Padrões
- **CSRF** nativo do Laravel para POST/PUT/PATCH/DELETE.
- **Headers**: Content-Security-Policy (mínima), X-Frame-Options: DENY, Referrer-Policy: strict-origin-when-cross-origin, HSTS (se HTTPS).
- **Cookies**: HttpOnly, Secure, SameSite=Lax.
- **Validações server-side** em todas as entradas; normalização pt-BR para strings; e-mail lowercase.
- **reCAPTCHA v3** em `/cadastro` e `/auth/magic-link/request`.

## Autenticação e RBAC
- **Magic Link** (passwordless) com expiração curta; revogação ao uso.
- **2FA TOTP** opcional para administradores (códigos de recuperação).
- Papéis: `admin` (pleno), `editor` (CRUD sem deletar/gerenciar campos), `guardiao` (CRUD limitado).
- Acesso administrativo protegido por middleware e políticas (Spatie).

## Rate Limit (DB)
- Sliding window por rota.
- Público `/cadastro`: **10 req/min/IP** (burst 20)
- Autenticado geral: **60 req/min/user** (burst 120)
- Exportações: **2 req/min/user**

## Auditoria
- `audit_logs`: `created`, `updated`, `deleted`, `exported`, etc.
- Guardar `actor_user_id`, `ip`, `user_agent`, `request_id`, `diff_json`.
- **Mascarar PII** sensível em diffs (ex.: e-mail parcialmente).

## Segredos
- `.env` fora do versionamento.
- Rotação periódica de credenciais.
- Proteger credenciais de SMTP e reCAPTCHA.
