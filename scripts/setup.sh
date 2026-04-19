#!/usr/bin/env bash
set -e

# ─────────────────────────────────────────────
#  Claude Code Starter — Setup Script
#  Copia templates y configuración a tu proyecto
# ─────────────────────────────────────────────

REPO_URL="https://github.com/TU_USUARIO/claude-code-starter"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(dirname "$SCRIPT_DIR")"
TARGET_DIR="$(pwd)"

CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo ""
echo -e "${CYAN}🤖 Claude Code Starter — Setup${NC}"
echo "────────────────────────────────────"
echo "Proyecto destino: $TARGET_DIR"
echo ""

# ── Selección de tipo de proyecto ──────────────

echo -e "${CYAN}¿Qué tipo de proyecto es este?${NC}"
echo "  1) Backend      (Node / Python / API)"
echo "  2) Full Stack   (Frontend + Backend)"
echo "  3) Mobile       (React Native / Flutter / Expo)"
echo "  4) Data / ML    (Python / Jupyter / pipelines)"
echo ""
read -rp "Elige [1-4]: " choice

case "$choice" in
  1) TEMPLATE="backend" ;;
  2) TEMPLATE="fullstack" ;;
  3) TEMPLATE="mobile" ;;
  4) TEMPLATE="data-ml" ;;
  *)
    echo -e "${RED}Opción inválida. Abortando.${NC}"
    exit 1
    ;;
esac

echo ""
echo -e "${GREEN}Template seleccionado: ${TEMPLATE}${NC}"
echo ""

# ── Verificar que no pisamos un CLAUDE.md existente ──

if [ -f "$TARGET_DIR/CLAUDE.md" ]; then
  echo -e "${YELLOW}⚠️  Ya existe un CLAUDE.md en este proyecto.${NC}"
  read -rp "¿Sobreescribir? [s/N]: " overwrite
  if [[ ! "$overwrite" =~ ^[sS]$ ]]; then
    echo "CLAUDE.md no modificado."
    SKIP_CLAUDE_MD=true
  fi
fi

# ── Copiar CLAUDE.md ──

if [ -z "$SKIP_CLAUDE_MD" ]; then
  cp "$REPO_ROOT/templates/$TEMPLATE/CLAUDE.md" "$TARGET_DIR/CLAUDE.md"
  echo -e "${GREEN}✓ CLAUDE.md copiado${NC}"
fi

# ── Crear CLAUDE.local.md ──

if [ ! -f "$TARGET_DIR/CLAUDE.local.md" ]; then
  cat > "$TARGET_DIR/CLAUDE.local.md" << 'EOF'
# Notas personales (no se sube al repo)
# Agrega aquí overrides, preferencias o contexto que solo aplica a tu setup local.

## Mi setup local
# Ejemplo: uso port 3001 en vez de 3000 porque tengo otro servicio
# Ejemplo: mi conexión a DB local es postgresql://localhost:5432/dev

## Notas en progreso
EOF
  echo -e "${GREEN}✓ CLAUDE.local.md creado${NC}"
fi

# ── Crear estructura .claude/ ──

mkdir -p "$TARGET_DIR/.claude/skills"
mkdir -p "$TARGET_DIR/.claude/agents"

# Copiar skills
for skill_dir in "$REPO_ROOT/.claude/skills"/*/; do
  skill_name=$(basename "$skill_dir")
  dest="$TARGET_DIR/.claude/skills/$skill_name"
  if [ ! -d "$dest" ]; then
    cp -r "$skill_dir" "$dest"
    echo -e "${GREEN}✓ Skill copiado: $skill_name${NC}"
  else
    echo -e "${YELLOW}⚠  Skill ya existe, omitido: $skill_name${NC}"
  fi
done

# Copiar agentes
for agent_file in "$REPO_ROOT/.claude/agents"/*.md; do
  agent_name=$(basename "$agent_file")
  dest="$TARGET_DIR/.claude/agents/$agent_name"
  if [ ! -f "$dest" ]; then
    cp "$agent_file" "$dest"
    echo -e "${GREEN}✓ Agente copiado: $agent_name${NC}"
  else
    echo -e "${YELLOW}⚠  Agente ya existe, omitido: $agent_name${NC}"
  fi
done

# ── Actualizar .gitignore ──

GITIGNORE="$TARGET_DIR/.gitignore"
if [ -f "$GITIGNORE" ]; then
  if ! grep -q "CLAUDE.local.md" "$GITIGNORE"; then
    echo "" >> "$GITIGNORE"
    echo "# Claude Code — notas personales" >> "$GITIGNORE"
    echo "CLAUDE.local.md" >> "$GITIGNORE"
    echo -e "${GREEN}✓ CLAUDE.local.md añadido a .gitignore${NC}"
  else
    echo -e "${YELLOW}⚠  CLAUDE.local.md ya estaba en .gitignore${NC}"
  fi
else
  echo "CLAUDE.local.md" > "$GITIGNORE"
  echo -e "${GREEN}✓ .gitignore creado con CLAUDE.local.md${NC}"
fi

# ── Resumen final ──

echo ""
echo "────────────────────────────────────"
echo -e "${GREEN}✅ Setup completado${NC}"
echo ""
echo "Próximos pasos:"
echo "  1. Edita ${CYAN}CLAUDE.md${NC} — completa los TODO con los datos reales de tu proyecto"
echo "  2. Abre Claude Code y corre ${CYAN}/init${NC} para que genere contexto adicional"
echo "  3. Revisa los skills en ${CYAN}.claude/skills/${NC} y adapta los comandos de deploy"
echo "  4. Customiza los agentes en ${CYAN}.claude/agents/${NC} según tu dominio"
echo ""
echo "Comandos disponibles en Claude Code:"
echo "  ${CYAN}/fix-issue <número>${NC}    → Resolver un issue de GitHub"
echo "  ${CYAN}/deploy <ambiente>${NC}     → Deploy con checklist"
echo "  ${CYAN}/code-review${NC}           → Revisar el diff actual"
echo "  ${CYAN}/db-migration <nombre>${NC} → Crear migración de DB"
echo ""
