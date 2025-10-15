# ERD (Visão textual simplificada)

sequences (name PK, current)

nucleos (id PK, nome, slug, ativo, ordem, created_at, updated_at)
aldeias (id PK, nome, slug, ativo, ordem, created_at, updated_at)
funcoes (id PK, nome, slug, ativo, ordem, created_at, updated_at)
especificas (id PK, nome, slug, ativo, ordem, created_at, updated_at)

cadastros (
  id PK, numero UNIQUE, nome, nome_normalizado, cracha, cracha_normalizado,
  email, email_normalizado UNIQUE, celular_e164, uf,
  nucleo_id FK -> nucleos.id,
  consent_version, consent_accepted_at,
  created_at, updated_at, is_deleted
)

cadastro_aldeia (cadastro_id FK -> cadastros.id, aldeia_id FK -> aldeias.id)
cadastro_funcao (cadastro_id FK -> cadastros.id, funcao_id FK -> funcoes.id)
cadastro_especifica (cadastro_id FK -> cadastros.id, especifica_id FK -> especificas.id)

audit_logs (id PK, actor_user_id, action, entity_type, entity_id, diff_json, ip, user_agent, request_id, created_at)
rate_limits (id PK, key_hash, window_start, count, route, UNIQUE key_hash+route)
exports (id PK, user_id, format, filters_json, status, file_path, available_until, created_at, updated_at)
