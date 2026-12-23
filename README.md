# Family Money Diary · ARA 3998

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Family Money Diary logo">

**Financial diary of family money education with timeline, milestones and monthly retrospective.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Financial diary of family money education with timeline, milestones and monthly retrospective. The demo is offline and deterministic: same input, same output, every time.

- A diary entry with date and amount is evidence your future self can trust.
- The monthly retrospective compares money in and out, not intentions.
- Your diary stays on this machine: export only what you choose to share.
- Milestones mark the timeline: first month kept, first goal reached, first debt gone.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:39980> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Diary entries** = `48.0`
- **Months covered** = `3.0`
- **Total money in** = `1800.0`
- **Total money out** = `1500.0`

Outputs:

- **Net over the period**: `300.0`
- **Average net per month**: `100.0`
- **Kept share of money in (%)**: `16.67`
- **Entries per month**: `16.0`

```console
$ ./bin/ara3998 demo
Family Money Diary
{"agent": "ara3998", "name": "Family Money Diary", "inputs": [48.0, 3.0, 1800.0, 1500.0], "result": [300.0, 100.0, 16.67, 16.0]}
$ ./bin/ara3998 calculate 48.0 3.0 1800.0 1500.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3998","port":39980}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your financial numbers never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational organization tool only: no personalized financial advice, no bank connection, no promise of return, and no product, investment, loan, tax or insurance recommendation for your case. Every number is one you type, rates are assumptions you choose, and scenarios are arithmetic, not forecasts. Real decisions need your own research and, when it matters, a qualified professional and official sources (bank statements, contracts, tax authority, insurer).

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked financial case, variant factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (39xx · Personal Finance & Everyday Economy).
