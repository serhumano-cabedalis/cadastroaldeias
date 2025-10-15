# ADR-0003: Autenticação por Magic Link e RBAC

Status: accepted
Data: 2025-10-15

## Contexto
Queremos fricção baixa e redução de superfície de ataque; administradores precisam de 2FA.

## Decisão
- **Magic Link** (passwordless) como padrão
- **2FA TOTP** opcional para administradores
- **RBAC** com Spatie: `admin`, `editor`, `guardiao`
- Middlewares de autorização no admin (Filament Policies)

## Consequências
- UX simples e segura
- Tokens de login expiram rapidamente; auditoria de acesso

## Alternativas consideradas
- Credenciais/senha: maior atrito e gestão de senha
- OAuth externo: adiciona dependências
