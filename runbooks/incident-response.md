# Runbook – Incident Response

## E-mail indisponível
- Verificar credenciais SMTP/SES e quota
- Fallback para SMTP local temporário
- Registrar incidente e impacto

## Banco lento/lotado
- Checar índices e consultas em exportações
- Reduzir concorrência de jobs
- Ajustar paginação

## Fila travada
- Reiniciar `queue:work`
- Isolar job problemático
- Revisar logs e tentar reprocessamento
