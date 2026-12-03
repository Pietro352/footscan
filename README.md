# ⚽ Footscan

**Risultati in diretta, marcatori, classifiche e dettagli delle partite di calcio** — in un'unica pagina web, senza build, senza dipendenze, senza chiavi API.

🔗 **Demo online:** https://pietro352.github.io/footscan/

---

## ✨ Funzionalità

- **Risultati live** con aggiornamento automatico (più frequente quando ci sono partite in corso o in partenza)
- **Striscia dei giorni**: naviga tra le partite passate e future (da 3 giorni prima a 6 giorni dopo)
- **14 competizioni**: Mondiali, Europei, Champions League, Europa League, Conference League, Serie A, Premier League, La Liga, Bundesliga, Ligue 1, Championship, Eredivisie, Primeira Liga e Brasile Serie A
- **Filtri** per competizione e per stato (tutte / live / finite / in programma)
- **Marcatori e cartellini rossi** direttamente nell'elenco delle partite
- **Dettaglio partita** con schede: Cronaca (o Info se non è ancora iniziata), Statistiche, Formazioni e video
- **Classifiche** di ogni campionato, con le zone (Champions, Europa, retrocessione…)
- **Squadra preferita** ⭐: tocca la stella accanto a una squadra per metterla in evidenza
- **8 temi**: Auto, Notte, Giorno, Stadio, Gazzetta, Oceano, Tramonto, Contrasto (alto contrasto)
- **Responsive** e pensato per il mobile
- **Archivio di riserva**: se i dati live non sono raggiungibili, usa `data/matches.json`

## 🧱 Struttura del progetto

```
footscan/
├── index.html          # L'intera app (HTML + CSS + JS in un solo file)
├── data/
│   └── matches.json    # Archivio di riserva (fallback)
├── favicon.svg
├── favicon-96.png
├── favicon-192.png
├── apple-touch-icon.png
└── og-image.png        # Anteprima per i social
```

## 🚀 Come usarlo

### Online
Apri direttamente https://pietro352.github.io/footscan/

### In locale
Serve un piccolo server statico (aprire il file con `file://` può bloccare le richieste di rete):

```bash
git clone https://github.com/Pietro352/footscan.git
cd footscan
python3 -m http.server 8080
```

Poi apri http://localhost:8080

### Pubblicazione
Essendo un sito completamente statico, funziona su **GitHub Pages**, **Netlify** o **Vercel** semplicemente caricando i file: nessuna configurazione richiesta.

## 🔌 Fonte dei dati

I dati arrivano dalle API pubbliche di ESPN:

| Dato | Endpoint |
|------|----------|
| Partite del giorno | `site.api.espn.com/apis/site/v2/sports/soccer/{lega}/scoreboard` |
| Dettaglio partita | `site.api.espn.com/apis/site/v2/sports/soccer/{lega}/summary?event={id}` |
| Classifiche | `site.api.espn.com/apis/v2/sports/soccer/{lega}/standings` |
| Stemmi squadre | `a.espncdn.com/i/teamlogos/soccer/500/` |

> Sono API non ufficiali e non documentate: possono cambiare o smettere di funzionare senza preavviso.

## ⚙️ Configurazione

Le costanti principali sono all'inizio dello script in `index.html`:

| Costante | Valore | Significato |
|----------|--------|-------------|
| `DAYS_BACK` | `3` | Giorni passati da caricare |
| `DAYS_AHEAD` | `6` | Giorni futuri da caricare |
| `LIVE_REFRESH_MS` | `45000` | Aggiornamento con partite live/in partenza |
| `IDLE_REFRESH_MS` | `180000` | Aggiornamento in assenza di partite live |
| `FULL_REFRESH_MS` | `300000` | Ricarica completa della finestra di giorni |
| `DETAIL_REFRESH_MS` | `30000` | Aggiornamento del dettaglio di una partita live |

### Aggiungere una competizione
Aggiungi una riga all'array `leagues`, usando lo *slug* ESPN della competizione:

```js
{ slug: 'ita.2', code: 'SB', name: 'Serie B' }
```

### Aggiungere un tema
Definisci i colori in un nuovo blocco `:root[data-theme="nome"]` nel CSS e aggiungi la voce all'array `THEMES`.

## 💾 Dati salvati nel browser

Footscan usa solo `localStorage`, con due chiavi, e non invia nulla a nessun server:

- `footscan:theme` — tema scelto
- `footscan:favorite` — squadra preferita

## 🛠️ Tecnologie

HTML, CSS e JavaScript puro (vanilla). Font: [Instrument Sans](https://fonts.google.com/specimen/Instrument+Sans) da Google Fonts.

## 📄 Licenza

Progetto personale a scopo dimostrativo. I dati e gli stemmi appartengono ai rispettivi proprietari (ESPN e relative società).

---

Fatto da [Pietro352](https://github.com/Pietro352)
