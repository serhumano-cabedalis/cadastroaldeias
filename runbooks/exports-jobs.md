# Runbook – Exportações (>100k)

## Fila e Scheduler
- Habilitar `php artisan queue:work`
- Cron: `* * * * * php artisan schedule:run`

## Processo
1. Admin cria export (filtros)
2. Job pagina registros e gera CSV/XLSX (Spout)
3. Salva em `storage/app/exports`
4. Gera link assinado com expiração (24–48h)
5. Limpeza automática de expirados

## Monitoramento
- Verificar tamanho do arquivo, tempo de processamento e métricas de erro
- Alerta se job > X minutos ou falhar N vezes
