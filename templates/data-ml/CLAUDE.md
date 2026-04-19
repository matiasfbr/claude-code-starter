# CLAUDE.md — Data / ML

## Comandos esenciales
```bash
# TODO: reemplaza con los comandos reales de tu proyecto
python -m pytest              # Correr tests
python -m pytest tests/unit/  # Solo tests unitarios
ruff check .                  # Linter
ruff format .                 # Formatter
mypy src/                     # Type checking
jupyter lab                   # Abrir notebooks
make pipeline                 # Correr pipeline completo
```

## Stack
- **Python**: TODO (3.10 / 3.11 / 3.12)
- **ML Framework**: TODO (PyTorch / TensorFlow / scikit-learn / JAX)
- **Data**: TODO (Pandas / Polars / DuckDB / Spark)
- **Notebooks**: TODO (Jupyter / Marimo / etc.)
- **Experiment tracking**: TODO (MLflow / W&B / etc.)
- **Pipeline**: TODO (Prefect / Airflow / DVC / etc.)

## Estilo de código
- TODO: convenciones del proyecto
- Ejemplo: type hints en todas las funciones
- Ejemplo: docstrings en formato NumPy/Google
- Ejemplo: no lógica en notebooks, extraer a módulos en `src/`
- Ejemplo: seeds fijos para reproducibilidad (`RANDOM_SEED = 42`)

## Estructura del proyecto
```
src/
├── data/             # Ingesta, limpieza, feature engineering
├── models/           # Definición y training de modelos
├── evaluation/       # Métricas y evaluación
├── pipelines/        # Orquestación de pipelines
└── utils/            # Utilidades compartidas
notebooks/            # Exploración (NO lógica de producción)
tests/
├── unit/
└── integration/
data/
├── raw/              # Datos originales (no modificar)
├── processed/        # Datos procesados
└── outputs/          # Resultados y modelos exportados
```

## Reglas de workflow

### Datos
- Los datos en `data/raw/` son inmutables — NUNCA modificar
- Documentar el origen y fecha de cada dataset
- Versionar datasets con DVC o equivalente

### Modelos
- Registrar TODOS los experimentos (no borrar runs fallidos)
- Guardar hiperparámetros y métricas para cada run
- Fijar seeds para reproducibilidad

### Notebooks
- Los notebooks son para exploración y presentación únicamente
- Todo código de producción va en `src/`
- Limpiar outputs antes de hacer commit: `jupyter nbconvert --clear-output`

### Testing
- Tests unitarios para transformaciones de datos y funciones de feature engineering
- Validar schemas de datos de entrada/salida
- Tests de smoke para pipelines completos

### Git
- Branch naming: `feat/`, `fix/`, `exp/` (para experimentos)
- TODO: define tu convención de commits

## Variables de entorno
```bash
# TODO
DATA_DIR=./data
MODEL_DIR=./models
MLFLOW_TRACKING_URI=
```

## Gotchas y comportamientos no obvios
- TODO: documenta quirks del proyecto (dependencias de versión, GPU requirements, etc.)
