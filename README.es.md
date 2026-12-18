<p align="center"><img src="assets/demo.gif" alt="ARA 2036 demo" width="720"></p>

<p align="center"><img src="assets/logo.svg" alt="ARA 2036 logo" width="140"></p>

# ARA 2036 — Cuaderno del Robot de Ganadería de Precisión

**Cuaderno para robots de monitoreo y bienestar ganadero: cobertura de collares, demanda de alimentación y controles de salud frente a capacidad robótica por grupo, grupos peor cubiertos primero.**

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

![CI](https://github.com/allyxzs/ara2036/actions/workflows/ci.yml/badge.svg)

## Qué hace

Cuaderno para robots de monitoreo y bienestar ganadero: cobertura de collares, demanda de alimentación y controles de salud frente a capacidad robótica por grupo, grupos peor cubiertos primero.

Cada elemento lleva `demand`, `capacity` y `urgency` (1–5). El planificador calcula utilización, margen, puntuación de prioridad (urgencia × utilización), estado OK/atención/crítico, totales y una recomendación (ampliar, reequilibrar o monitorear).

- Unique dark premium dashboard: barn sensor collars, accent `#fb923c`
- Trilingual interface EN (default) / PT / ES with saved preference
- CLI + local JSON API, deterministic offline demo, chart SVG from the code itself

## Interfaz

![ARA 2036](assets/print.png)

## Gráfico generado por el propio código

![chart](assets/grafico.svg)

## Ejecutar localmente

Go, standard library only.

```bash
./bin/ara2036 demo
./bin/ara2036 plan exemplo/items.json
./bin/ara2036 grafico assets/grafico.svg
./bin/ara2036 serve   # http://127.0.0.1:20360
make check
```

## Demo determinista

```text
$ ./bin/ara2036 demo
ARA 2036 — Precision Livestock Robot Notebook (demo, 2026-12-18)
... utilization, headroom, priority score and status per item (animals) ...
```

## Ejemplo de entrada

Datos ficticios y fijos en [`exemplo/items.json`](exemplo/items.json), totalmente sin conexión.

## API local

| Method | Route | Description |
|---|---|---|
| GET | `/api/health` | `{"ok":true,"agente":"ara2036","porta":20360}` |
| GET | `/api/demo` | deterministic demo summary |
| POST | `/api/plan` | plan from JSON body `{"items":[...]}` |

## Pruebas

```bash
make check
```

Cubre las matemáticas del núcleo, validación, los tres diccionarios de la UI (mismas claves), enlaces de los README y la API local.

## Privacidad

Local primero: escucha solo en `127.0.0.1`, sin red externa, sin CDN, sin telemetría, solo biblioteca estándar, cero dependencias.

## Límites honestos

Solo apoyo a la planificación, basado únicamente en los números que usted proporciona. No lee sensores, no controla equipos ni reemplaza la orientación profesional, de seguridad, ambiental u oficial. Los datos de la demo son ficticios y fijos (2026-12-18).

## Licencia

MIT © 2026 allyxzs
