# Security Review Checklist

- [ ] CSRF ativo em rotas mutáveis
- [ ] Headers de segurança (CSP, XFO, HSTS) configurados
- [ ] Cookies HttpOnly/Secure/SameSite
- [ ] Rate-limit aplicado em rotas públicas e sensíveis
- [ ] Auditoria registrada em operações críticas
- [ ] Segredos no `.env` (sem versionamento)
