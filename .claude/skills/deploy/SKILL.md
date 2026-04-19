---
name: deploy
description: Deploy a un ambiente específico con checklist de seguridad. Uso: /deploy staging | /deploy production
disable-model-invocation: true
---

Realiza el deploy al ambiente: $ARGUMENTS

⚠️ Si el ambiente es `production`, confirma con el usuario antes de continuar.

Sigue estos pasos:

1. **Pre-checks**
   - Verifica que estás en la branch correcta (`main` para producción, `develop` para staging)
   - Asegúrate de que no hay cambios sin commitear (`git status`)
   - Confirma que los tests pasan localmente

2. **Build**
   - Corre el proceso de build del proyecto
   - Verifica que el build termina sin errores

3. **Deploy**
   - TODO: ajusta el comando de deploy real de tu proyecto
   - Ejemplo: `npm run deploy:$ARGUMENTS`
   - Monitorea el output buscando errores

4. **Verificación post-deploy**
   - Verifica que el servicio responde correctamente
   - Corre smoke tests si existen
   - Revisa logs en busca de errores inmediatos

5. **Reporte**
   - Informa el resultado del deploy (éxito o fallo con detalles)
   - Si falló, describe el error y el estado actual del ambiente
