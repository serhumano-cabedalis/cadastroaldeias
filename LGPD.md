# LGPD

## Base legal e consentimento
- Consentimento explícito e versionado no ato do cadastro.
- Página pública de Política de Privacidade com informações do controlador e contato.

## Direitos do Titular
- Processo de **exportação** e **eliminação** via ticket assíncrono (ver runbook).
- Verificação de identidade antes de executar ações.
- Registro em auditoria de todas as operações.

## Retenção e descarte
- **Cadastros**: 5 anos após a última atividade.
- **Logs/auditoria**: 2 anos.
- **Exportações**: 90 dias.
- Backups criptografados com ciclo 30/90 e teste mensal de restauração.

## Minimização de dados
- Apenas campos necessários (ver dicionário de dados).
- Uso de `*_normalizado` para busca, mantendo valor original para exibição.
