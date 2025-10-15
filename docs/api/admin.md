# API – Admin (conceitual)

> A UI admin é Filament; estas rotas servem para integrações internas/automação.

## Autenticação
- Sessão via Magic Link (web). Para chamadas API, usar token Sanctum com escopo controlado.

## Rotas principais (exemplos)
- `GET /admin/cadastros` – lista com filtros (nome, núcleo, funções, aldeias, período)
- `POST /admin/cadastros` – cria cadastro (validações server-side)
- `PUT /admin/cadastros/{id}` – atualiza
- `DELETE /admin/cadastros/{id}` – soft delete (apenas Admin)
- `POST /admin/exports` – cria export (CSV/XLSX) com filtros
- `GET /admin/exports/{id}` – status e link assinado quando pronto

## RBAC (resumo)
- Admin: total
- Editor: sem delete e sem gerenciar campos
- Guardião: CRUD limitado conforme políticas
