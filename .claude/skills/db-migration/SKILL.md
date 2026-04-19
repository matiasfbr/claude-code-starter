---
name: db-migration
description: Crea y valida una migración de base de datos de forma segura. Uso: /db-migration descripcion_del_cambio
disable-model-invocation: true
---

Crea una migración de base de datos para: $ARGUMENTS

⚠️ Las migraciones aplicadas en producción son IRREVERSIBLES. Proceder con cuidado.

1. **Analizar el cambio**
   - Entiende exactamente qué cambio de schema se necesita
   - Revisa las migraciones existentes para entender el estado actual
   - Identifica tablas y columnas afectadas

2. **Crear la migración**
   - Genera el archivo de migración con nombre descriptivo y timestamp
   - TODO: ajusta el comando según tu ORM (`npx prisma migrate dev` / `alembic revision` / etc.)
   - Asegúrate de incluir tanto `up` como `down` migration

3. **Revisar el SQL generado**
   - Lee el SQL antes de aplicar
   - Verifica que no hace DROP de columnas con datos importantes
   - Confirma que los índices necesarios están incluidos

4. **Aplicar en desarrollo**
   - Aplica la migración en el ambiente local
   - Verifica que la aplicación sigue funcionando correctamente

5. **Validar**
   - Corre los tests relacionados con el modelo afectado
   - Verifica que la migración de rollback también funciona

6. **Documentar**
   - Si el cambio es significativo, añade un comentario en la migración explicando el porqué
