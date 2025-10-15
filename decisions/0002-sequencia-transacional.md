# ADR-0002: Sequência Transacional Sem Lacunas

Status: accepted
Data: 2025-10-15

## Contexto
Número do cadastro deve ser sequencial (1..999999) sem lacunas visíveis ao usuário.

## Decisão
- Tabela `sequences(name PK, current BIGINT)`
- Alocação em **transação** com `SELECT ... FOR UPDATE` e incremento
- Persistir valor em `cadastros.numero` (UNIQUE)

## Consequências
- Evita lacunas causadas por auto-increment
- Requer transação por criação de cadastro

## Alternativas consideradas
- AUTO_INCREMENT: simples, porém com lacunas
- SEQUENCE nativo: indisponível em MariaDB para uso com Prisma/ORMs externos
