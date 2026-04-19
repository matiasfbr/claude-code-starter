# CLAUDE.md — Mobile

## Comandos esenciales
```bash
# TODO: reemplaza con los comandos reales de tu proyecto
npm run start          # Metro bundler
npm run ios            # Correr en iOS simulator
npm run android        # Correr en Android emulator
npm test               # Tests
npm run lint           # Linter
npm run typecheck      # Type checking
npx pod-install        # Instalar pods iOS (después de cambios nativos)
```

## Stack
- **Framework**: TODO (React Native / Flutter / Expo / etc.)
- **Navigation**: TODO (React Navigation / Expo Router / etc.)
- **State**: TODO (Zustand / Redux / Jotai / etc.)
- **API client**: TODO (React Query / SWR / Axios / etc.)
- **Testing**: TODO (Jest / Detox / etc.)

## Estilo de código
- TODO: convenciones del proyecto
- Ejemplo: StyleSheet.create() para estilos, no inline
- Ejemplo: componentes de pantalla en `screens/`, reutilizables en `components/`
- Ejemplo: usar platform-specific files `.ios.tsx` / `.android.tsx` solo cuando sea necesario

## Estructura del proyecto
```
src/
├── screens/         # Pantallas de la app
├── components/      # Componentes reutilizables
├── navigation/      # Stack, Tab, Drawer navigators
├── hooks/           # Custom hooks
├── services/        # Llamadas a API
├── store/           # Estado global
├── utils/           # Utilidades
└── assets/          # Imágenes, fuentes, etc.
```

## Reglas de workflow

### UI / UX
- Siempre verificar en ambas plataformas (iOS + Android) para cambios de UI
- Respetar safe areas en iOS (useSafeAreaInsets)
- Usar el emulador con la extensión de Chrome cuando sea posible para verificar visualmente

### Performance
- No hacer fetch en el render, usar hooks de data fetching
- Memoizar callbacks y componentes costosos con useCallback / useMemo / memo
- Evitar re-renders innecesarios

### Nativo
- Después de agregar dependencias con código nativo, correr `npx pod-install`
- Documentar cualquier paso de configuración nativa en este archivo

### Git
- Branch naming: `feat/`, `fix/`, `chore/`
- TODO: define tu convención de commits

## Variables de entorno
```bash
# TODO: usa react-native-config o expo-constants
API_URL=
```

## Gotchas y comportamientos no obvios
- TODO: documenta quirks del proyecto (versiones específicas, pasos de build, etc.)
