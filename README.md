# 🤖 Claude Code Starter

Plantillas y configuraciones para arrancar cualquier proyecto con Claude Code siguiendo las mejores prácticas oficiales.

## ¿Qué incluye?

```
claude-code-starter/
├── templates/              # CLAUDE.md por tipo de proyecto
│   ├── backend/
│   ├── fullstack/
│   ├── mobile/
│   └── data-ml/
├── .claude/
│   ├── skills/             # Workflows reutilizables
│   │   ├── fix-issue/      # Reparar un issue de GitHub
│   │   ├── deploy/         # Deploy a staging/producción
│   │   ├── code-review/    # Revisión de código
│   │   └── db-migration/   # Gestión de migraciones
│   └── agents/             # Subagentes especializados
│       ├── security-reviewer.md
│       ├── test-writer.md
│       └── refactor-expert.md
├── scripts/
│   └── setup.sh            # Script de setup automático
└── README.md
```

---

## Inicio rápido

### Opción A — Script automático (recomendado)

```bash
# Desde la raíz de tu proyecto:
curl -fsSL https://raw.githubusercontent.com/TU_USUARIO/claude-code-starter/main/scripts/setup.sh | bash
```

El script te pregunta el tipo de proyecto y copia todo lo necesario.

### Opción B — Manual

```bash
# 1. Clona este repo
git clone https://github.com/TU_USUARIO/claude-code-starter.git

# 2. Corre el script de setup en tu proyecto
cd tu-proyecto
bash ../claude-code-starter/scripts/setup.sh
```

---

## Cómo usar cada pieza

### CLAUDE.md
Archivo central que Claude lee al inicio de **cada conversación**. Incluye comandos del proyecto, estilo de código y reglas de workflow.

Después del setup, **edita `CLAUDE.md`** y completa las secciones marcadas con `TODO`.

### Skills (`/nombre-skill`)
Workflows reutilizables que Claude ejecuta paso a paso. Invócalos directamente en Claude Code:

| Skill | Comando | Qué hace |
|-------|---------|----------|
| fix-issue | `/fix-issue 123` | Analiza y resuelve un issue de GitHub |
| deploy | `/deploy staging` | Deploy con checklist completo |
| code-review | `/code-review` | Revisa el diff actual |
| db-migration | `/db-migration add_users_table` | Crea y valida una migración |

### Subagentes
Especialistas que Claude invoca en contexto aislado. Úsalos así:

```
"Usa el subagente security-reviewer para revisar src/auth/"
"Usa el subagente test-writer para cubrir los casos edge de UserService"
```

---

## Workflow recomendado para tareas grandes

```
1. Plan Mode  →  Explorar sin cambios ("lee /src y entiende la arquitectura")
2. Plan Mode  →  Planificar ("¿qué archivos cambian para agregar X?")
3. Normal Mode → Implementar con verificación ("implementa y corre los tests")
4. Normal Mode → Commit + PR ("commit descriptivo y abre PR")
```

## Gestión de contexto

| Situación | Acción |
|-----------|--------|
| Cambias de tarea | `/clear` |
| Corregiste 2+ veces lo mismo | `/clear` + prompt mejor |
| Sesión larga con ruido | `/compact Focus on [tema]` |
| Pregunta rápida sin acumular contexto | `/btw tu pregunta` |
| Investigar sin contaminar contexto | `"usa un subagente para investigar X"` |

---

## Personalización

Después del setup, ajusta según tu stack:

- **`CLAUDE.md`** → comandos reales de tu proyecto (`npm run dev`, `pytest`, etc.)
- **`.claude/skills/deploy/SKILL.md`** → tu proceso de deploy real
- **`.claude/agents/`** → añade agentes para tu dominio específico
- **`.gitignore`** → `CLAUDE.local.md` ya está incluido (notas personales)

---

## Recursos oficiales

- [Best Practices](https://code.claude.com/docs/en/best-practices)
- [Skills](https://code.claude.com/docs/en/skills)
- [Sub-agents](https://code.claude.com/docs/en/sub-agents)
- [Hooks](https://code.claude.com/docs/en/hooks-guide)
- [Permission Modes](https://code.claude.com/docs/en/permission-modes)
