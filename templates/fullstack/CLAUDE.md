# CLAUDE.md — Full Stack

## Comandos esenciales
```bash
# TODO: reemplaza con los comandos reales de tu proyecto
npm run dev          # Levantar frontend + backend
npm run dev:client   # Solo frontend
npm run dev:server   # Solo backend
npm test             # Todos los tests
npm run test:e2e     # Tests end-to-end
npm run lint         # Linter
npm run typecheck    # Type checking
npm run build        # Build completo
```

## Stack
- **Frontend**: TODO (Next.js / React / Vue / etc.)
- **Backend**: TODO (Express / FastAPI / tRPC / etc.)
- **DB**: TODO (PostgreSQL / SQLite / etc.)
- **ORM**: TODO (Prisma / Drizzle / etc.)
- **Auth**: TODO (NextAuth / Clerk / Supabase / etc.)
- **Styling**: TODO (Tailwind / CSS Modules / etc.)
- **Testing**: TODO (Vitest / Playwright / Cypress / etc.)

## Estilo de código

### Frontend
- TODO: convenciones de componentes (functional, naming, etc.)
- Ejemplo: componentes en PascalCase, hooks en camelCase con "use"
- Ejemplo: no lógica de negocio en componentes, extraer a hooks/servicios

### Backend
- TODO: convenciones de servicios y controladores
- Ejemplo: servicios para lógica, controladores solo para HTTP

## Estructura del proyecto
```
apps/
├── web/              # Frontend
│   ├── components/
│   ├── pages/ (o app/)
│   ├── hooks/
│   └── lib/
└── api/              # Backend
    ├── routes/
    ├── services/
    └── models/
packages/
└── shared/           # Tipos y utils compartidos
```

## Reglas de workflow

### UI
- Siempre tomar screenshot después de cambios visuales para verificar
- Usar el Chrome extension para verificar UI en el browser
- Componentes reutilizables van en `components/ui/`

### API & Data
- Validar input en frontend Y backend (nunca solo en uno)
- Tipar las respuestas de API con interfaces compartidas en `packages/shared`
- Toda mutación de datos debe tener optimistic update en el cliente

### Testing
- Unit tests para lógica de negocio en servicios
- Tests de integración para endpoints críticos
- E2E para flujos principales (login, checkout, etc.)

### Git
- Branch naming: `feat/`, `fix/`, `chore/`
- TODO: define tu convención de commits

## Variables de entorno
```bash
# TODO: lista las variables necesarias
DATABASE_URL=
NEXTAUTH_SECRET=
NEXT_PUBLIC_API_URL=
```

## Gotchas y comportamientos no obvios
- TODO: documenta quirks del proyecto
