# CLAUDE.md — Backend

## Comandos esenciales
```bash
# TODO: reemplaza con los comandos reales de tu proyecto
npm run dev          # Levantar servidor local
npm test             # Correr tests
npm run test:watch   # Tests en modo watch
npm run lint         # Linter
npm run typecheck    # Type checking
npm run build        # Build de producción
```

## Stack
- **Runtime**: TODO (Node 20 / Python 3.11 / etc.)
- **Framework**: TODO (Express / FastAPI / NestJS / etc.)
- **ORM**: TODO (Prisma / SQLAlchemy / TypeORM / etc.)
- **DB**: TODO (PostgreSQL / MySQL / MongoDB / etc.)
- **Testing**: TODO (Jest / Pytest / Vitest / etc.)

## Estilo de código
- TODO: define las convenciones de tu proyecto
- Ejemplo: usar ES modules (import/export), no CommonJS
- Ejemplo: async/await, no callbacks
- Ejemplo: interfaces > types en TypeScript

## Estructura del proyecto
```
src/
├── routes/       # Endpoints HTTP
├── services/     # Lógica de negocio
├── models/       # Modelos de datos
├── middleware/   # Middlewares
└── utils/        # Utilidades compartidas
```

## Reglas de workflow

### Testing
- Siempre correr tests después de cambios: `npm test`
- Preferir tests individuales sobre la suite completa para velocidad
- Los tests deben pasar antes de cualquier commit

### Base de datos
- NUNCA modificar migraciones ya aplicadas en producción
- Crear nueva migración para cada cambio de schema
- Revisar el plan de migración antes de ejecutar

### API
- Versionar endpoints: `/v1/`, `/v2/`
- Usar kebab-case para URLs: `/api/v1/user-profiles`
- Incluir paginación en todos los endpoints de lista
- Siempre validar input con schema (Zod / Pydantic / etc.)

### Git
- Branch naming: `feat/`, `fix/`, `chore/`
- Un PR por feature/fix
- TODO: define tu convención de commits (conventional commits, etc.)

## Variables de entorno requeridas
```bash
# TODO: lista las variables de entorno necesarias
DATABASE_URL=
PORT=
NODE_ENV=
```

## Gotchas y comportamientos no obvios
- TODO: documenta quirks del proyecto que Claude no puede inferir del código
