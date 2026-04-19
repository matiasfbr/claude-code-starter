---
name: code-review
description: Revisa el diff actual o un PR de GitHub en busca de problemas. Uso: /code-review | /code-review 42 (número de PR)
---

Realiza una revisión de código de: $ARGUMENTS

Si $ARGUMENTS está vacío, revisa el diff actual (`git diff HEAD`).
Si $ARGUMENTS es un número, revisa ese PR con `gh pr view $ARGUMENTS --json files,additions,deletions,body`.

Analiza el código con foco en:

1. **Correctness**
   - ¿La lógica es correcta?
   - ¿Se manejan todos los edge cases?
   - ¿Hay race conditions o problemas de concurrencia?
   - ¿Los tipos son correctos?

2. **Seguridad**
   - ¿Hay inputs sin validar?
   - ¿Se exponen datos sensibles?
   - ¿Hay posibles injection vulnerabilities?
   - ¿Los permisos/auth están bien aplicados?

3. **Performance**
   - ¿Hay N+1 queries?
   - ¿Hay operaciones costosas en hot paths?
   - ¿Se usa caché donde corresponde?

4. **Mantenibilidad**
   - ¿El código es legible y bien nombrado?
   - ¿Hay duplicación que debería extraerse?
   - ¿Faltan tests para los casos nuevos?

5. **Consistencia con el proyecto**
   - ¿Sigue los patrones existentes del codebase?
   - ¿Respeta las convenciones de CLAUDE.md?

Entrega el reporte agrupado por severidad: 🔴 Crítico | 🟡 Importante | 🟢 Sugerencia
