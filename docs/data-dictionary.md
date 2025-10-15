# Dicionário de Dados

## Convenções
- `*_normalizado`: armazenar versão MAIÚSCULAS (pt-BR) para busca. E-mail em minúsculo.
- Datas em UTC.

## sequences
- `name` (PK), `current` (BIGINT) – controla numeração sem lacunas (1..999999).

## cadastros
- `id` BIGINT PK (AI)
- `numero` BIGINT UNIQUE (gerado via `sequences` em transação)
- `nome` VARCHAR(200) **(exibição)**; `nome_normalizado` VARCHAR(200) **(busca, ≤32 chars efetivos)**
- `cracha` VARCHAR(64) **(exibição)**; `cracha_normalizado` VARCHAR(64) **(busca, ≤15 chars)**
- `email` VARCHAR(255) **(exibição)**; `email_normalizado` VARCHAR(255) UNIQUE
- `celular_e164` VARCHAR(20) (+55DDDNXXXXXXXX) – validado a partir de 11 dígitos
- `uf` CHAR(2)
- FKs: `nucleo_id`, `aldeia_id` (se seleção única) ou tabelas de junção (para multi)
- `consent_version` INT, `consent_accepted_at` DATETIME
- `created_at`, `updated_at`, `is_deleted` TINYINT(1)

### Multi-seleções (tabelas de junção)
- `cadastro_aldeia` (cadastro_id, aldeia_id)
- `cadastro_funcao` (cadastro_id, funcao_id)
- `cadastro_especifica` (cadastro_id, especifica_id)

## Catálogos
Campos comuns: `id`, `nome`, `slug`, `ativo` (TINYINT), `ordem`, `created_at`, `updated_at`

- `nucleos` – seleção única no cadastro
- `aldeias` – histórico “já fez” e “já serviu” (multi)
- `funcoes` – “já exerceu” (multi)
- `especificas` – “atuais 2025” (multi)

## audit_logs
- `id`, `actor_user_id`, `action`, `entity_type`, `entity_id`, `diff_json`, `ip`, `user_agent`, `request_id`, `created_at`

## rate_limits
- `key_hash`, `window_start`, `count`, `route` (UNIQUE key_hash+route)

## exports
- `id`, `user_id`, `format` ('csv'|'xlsx'), `filters_json`, `status`, `file_path`, `available_until`, timestamps
