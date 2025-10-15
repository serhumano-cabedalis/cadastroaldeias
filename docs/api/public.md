# API – Público (conceitual)

## Rotas
- `POST /cadastro` – cria um cadastro público
  - reCAPTCHA v3 obrigatório
  - Validações: todos os campos obrigatórios; normalização pt-BR no backend
  - Retorna: `numero` do cadastro
