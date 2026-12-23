# Diario del Dinero en Familia · ARA 3998

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Diario del Dinero en Familia logo">

**Diario financiero de educación financiera en familia con línea de tiempo, hitos y retrospectiva mensual.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Diario financiero de educación financiera en familia con línea de tiempo, hitos y retrospectiva mensual. La demo es offline y determinista: misma entrada, misma salida, siempre.

- Un registro con fecha y valor es evidencia en la que tu yo futuro puede confiar.
- La retrospectiva mensual compara lo que entró y salió, no intenciones.
- Tu diario queda en esta máquina: exporta solo lo que elijas compartir.
- Los hitos marcan la línea de tiempo: primer mes guardado, primera meta, primera deuda pagada.

![Captura de la interfaz](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:39980> — EN by default, PT/ES in the selector (preference saved).

## Ejemplo real (demo determinista)

Entradas (see `exemplo/entrada.json`):

- **Registros en el diario** = `48.0`
- **Meses cubiertos** = `3.0`
- **Total que entró** = `1800.0`
- **Total que salió** = `1500.0`

Salidas:

- **Saldo del período**: `300.0`
- **Saldo medio por mes**: `100.0`
- **Parte guardada de lo que entró (%)**: `16.67`
- **Registros por mes**: `16.0`

```console
$ ./bin/ara3998 demo
Family Money Diary
{"agent": "ara3998", "name": "Family Money Diary", "inputs": [48.0, 3.0, 1800.0, 1500.0], "result": [300.0, 100.0, 16.67, 16.0]}
$ ./bin/ara3998 calculate 48.0 3.0 1800.0 1500.0 3
```

![Cifra principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3998","port":39980}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib solo en `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y las specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tus números financieros nunca salen de esta máquina; la exportación e importación son archivos JSON locales que tú controlas.

## Límites honestos

Herramienta educativa de organización solamente: sin recomendación financiera personalizada, sin conectar cuenta bancaria, sin promesa de retorno y sin recomendación de producto, inversión, préstamo, impuesto o seguro para tu caso. Cada número lo escribes tú, las tasas son supuestos que eliges y los escenarios son aritmética, no previsión. Las decisiones reales piden tu propia investigación y, cuando importa, un profesional cualificado y fuentes oficiales (extractos, contratos, hacienda, aseguradora).

## Pruebas

`make check` corre `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso financiero verificado a mano, variante, validación, límites educativos en los tres idiomas, exportación/importación locales, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, textos alternativos - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Part of the ARA family (39xx · Personal Finance & Everyday Economy).
