---
name: fix-issue
description: Analiza y resuelve un issue de GitHub completo, desde lectura hasta PR
disable-model-invocation: true
---

Analiza y resuelve el issue de GitHub: $ARGUMENTS

Sigue estos pasos en orden:

1. **Leer el issue**
   - Usa `gh issue view $ARGUMENTS` para obtener los detalles completos
   - Identifica el comportamiento esperado vs el actual

2. **Entender el contexto**
   - Busca en el codebase los archivos relevantes al problema
   - Lee el código relacionado para entender la causa raíz
   - Revisa si hay tests existentes para esta funcionalidad

3. **Planificar la solución**
   - Identifica exactamente qué archivos necesitan cambiar
   - Define el approach antes de escribir código

4. **Implementar**
   - Escribe un test que reproduzca el bug (debe fallar primero)
   - Implementa el fix
   - Verifica que el test ahora pasa
   - Asegúrate de que los demás tests siguen pasando

5. **Verificar calidad**
   - Corre el linter y typecheck
   - Revisa que no hay regresiones

6. **Commit y PR**
   - Crea un commit descriptivo que referencie el issue
   - Abre un PR con descripción del problema y la solución
   - Usa `gh pr create` con título y body descriptivos
