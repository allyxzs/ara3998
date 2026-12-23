# Diário do Dinheiro em Família · ARA 3998

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Diário do Dinheiro em Família logo">

**Diário financeiro de educação financeira em família com linha do tempo, marcos e retrospectiva mensal.** Crystal, local-first, trilingual (EN/PT/ES).

## O que faz

Diário financeiro de educação financeira em família com linha do tempo, marcos e retrospectiva mensal. A demo é offline e determinística: mesma entrada, mesma saída, sempre.

- Registro com data e valor é evidência em que seu eu futuro pode confiar.
- A retrospectiva mensal compara o que entrou e saiu, não intenções.
- Seu diário fica nesta máquina: exporte só o que você escolher compartilhar.
- Marcos pontuam a linha do tempo: primeiro mês guardado, primeira meta, primeira dívida quitada.

![Print da interface](assets/print.png)

## Como rodar

Você precisa do [Crystal](https://crystal-lang.org/install/) 1.10+ (sem shards, só stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Depois abra <http://127.0.0.1:39980> — EN by default, PT/ES in the selector (preference saved).

## Exemplo real (demo determinística)

Entradas (see `exemplo/entrada.json`):

- **Registros no diário** = `48.0`
- **Meses cobertos** = `3.0`
- **Total que entrou** = `1800.0`
- **Total que saiu** = `1500.0`

Saídas:

- **Saldo do período**: `300.0`
- **Saldo médio por mês**: `100.0`
- **Parcela guardada do que entrou (%)**: `16.67`
- **Registros por mês**: `16.0`

```console
$ ./bin/ara3998 demo
Family Money Diary
{"agent": "ara3998", "name": "Family Money Diary", "inputs": [48.0, 3.0, 1800.0, 1500.0], "result": [300.0, 100.0, 16.67, 16.0]}
$ ./bin/ara3998 calculate 48.0 3.0 1800.0 1500.0 3
```

![Figura principal por variante](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3998","port":39980}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitetura

Programa Crystal único: núcleo de cálculo puro, CLI e `HTTP::Server` da stdlib só em `127.0.0.1`. A página trilíngue (EN padrão, PT, ES, preferência salva em `localStorage`) vai embutida no binário; a mesma fórmula roda no navegador, na CLI e no `POST /api/calculate`, e os specs prendem os três aos mesmos números.

## Privacidade

Local e privado: sem conta, sem nuvem, sem telemetria, sem requisições externas. Seus números financeiros nunca saem desta máquina; exportação e importação são arquivos JSON locais que você controla.

## Limites honestos

Ferramenta educativa de organização apenas: sem recomendação financeira personalizada, sem conectar conta bancária, sem promessa de retorno e sem recomendação de produto, investimento, empréstimo, imposto ou seguro para o seu caso. Cada número é digitado por você, as taxas são premissas que você escolhe e cenários são aritmética, não previsão. Decisões reais pedem sua própria pesquisa e, quando importa, profissional qualificado e fontes oficiais (extratos, contratos, receita, seguradora).

## Testes

`make check` roda `crystal tool format --check`, `crystal spec` (matemática do núcleo com caso financeiro conferido à mão, variante, validação, limites educativos nos três idiomas, exportação/importação locais, página trilíngue, exemplo de acessibilidade - skip link, foco visível, aria-live, movimento reduzido, textos alternativos - READMEs linkados, gráfico determinístico), a demo, diff do gráfico e build limpo.

## Licença

MIT © 2026 allyxzs. Part of the ARA family (39xx · Personal Finance & Everyday Economy).
