# Runbook – Backup & Restore

## Backup
- Dump diário e semanal (criptografado)
- Retenção: 30 dias diários + 3 mensais (90 dias)
- Incluir schema + dados

## Restore (teste mensal)
1. Provisionar base temporária
2. Restaurar dump
3. Rodar smoke tests
4. Registrar resultado (tempo total, erros)
