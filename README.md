# ⚽ Footscan

**Risultati in diretta di 21 sport, pronostici e le tue squadre** — in un'unica pagina web, senza build, senza dipendenze, senza chiavi API, gratis e senza login.

🔗 **Demo online:** https://pietro352.github.io/footscan/

---

## ✨ Funzionalità

- **Risultati principali di oggi** in alto nella home: i risultati del giorno dei campionati più importanti, di tutti gli sport (calcio, basket, tennis, atletica e Olimpiadi…)
- **Selettore sport** sotto i risultati principali: 21 sport, ognuno con la sua icona. Il calcio è primo ed è sempre selezionato di default
- **Risultati live** con aggiornamento automatico (più frequente quando ci sono partite in corso o in partenza)
- **Striscia dei giorni**: naviga tra le partite passate e future (da 3 giorni prima a 6 giorni dopo)
- **46 leghe in 21 sport**: calcio (Mondiali, Europei, Champions League, Europa League, Conference League, Serie A, Serie B, Serie C, Premier League, La Liga, Bundesliga, Ligue 1, Championship, Eredivisie, Primeira Liga e Brasile Serie A), basket (NBA, WNBA, NCAA), football USA (NFL), baseball (MLB), hockey (NHL), tennis (ATP, WTA), golf, Formula 1, rugby, cricket, pallavolo, pallamano, hockey prato, lacrosse, softball, pallanuoto, football australiano, pugilato, MMA, eSports e atletica/Olimpiadi
- **Filtri** per competizione e per stato (tutte / live / finite / in programma)
- **Marcatori e cartellini rossi** direttamente nell'elenco delle partite
- **Dettaglio partita** con schede: Cronaca (o Info se non è ancora iniziata), Statistiche, Formazioni, video e Pronostico
- **Classifiche** dei campionati di squadra, con le zone (Champions, Europa, retrocessione…)
- **Le mie squadre** ⭐: tocca la stella accanto a una squadra per aggiungerla alle preferite (anche più di una, anche di sport diversi); in alto trovi in diretta, ultimo risultato e prossima partita delle tue squadre
- **Campionati minori italiani**: Serie D, Eccellenza, giovanili, calcio a 5 e femminile sono segnati "In arrivo" e appariranno solo quando ESPN li fornirà — niente dati inventati
- **8 temi**: Auto, Notte, Giorno, Stadio, Gazzetta, Oceano, Tramonto, Contrasto (alto contrasto)
- **Responsive** e pensato per il mobile
- **Archivio di riserva**: se i dati live non sono raggiungibili, usa `data/matches.json` (solo calcio, legacy)

## 🧱 Struttura del progetto

```
footscan/
├── index.html          # L'intera app (HTML + CSS + JS in un solo file)
├── data/
│   └── matches.json    # Archivio di riserva (fallback, solo calcio — legacy)
├── db/
│   └── predictions.sql # Schema Turso/SQLite per i pronostici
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

I dati arrivano dalle API pubbliche di ESPN, direttamente dal browser:

| Dato | Endpoint |
|------|----------|
| Partite del giorno | `site.api.espn.com/apis/site/v2/sports/{sport}/{lega}/scoreboard` |
| Dettaglio partita | `site.api.espn.com/apis/site/v2/sports/{sport}/{lega}/summary?event={id}` |
| Classifiche | `site.api.espn.com/apis/v2/sports/{sport}/{lega}/standings` |
| Stemmi squadre | `a.espncdn.com/i/teamlogos/{sport}/500/` |

> Sono API non ufficiali e non documentate: possono cambiare o smettere di funzionare senza preavviso. Solo il calcio è verificato sul campo in questo repo: gli altri sport usano lo stesso schema, ma la copertura di ogni lega va verificata. Se ESPN non serve una lega, risulta "non disponibile" — mai dati inventati.

> La GitHub Action che aggiorna `data/matches.json` è vecchia e non più usata: il meccanismo live è la chiamata diretta a ESPN dal browser.

## 🎯 Pronostici

Dal dettaglio di una partita puoi salvare il tuo pronostico (punteggio finale). Per ora i pronostici restano nel tuo browser (`localStorage`); lo schema per salvarli anche sul server è in `db/predictions.sql`, compatibile con Turso/libSQL/SQLite.

**Non servono 10 GB:** un pronostico pesa ~150 byte; 10.000 pronostici sono ~1,5 MB. Il piano gratuito di Turso (o un SQLite locale) basta per partire.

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

### Aggiungere uno sport o una lega
Aggiungi una voce all'array `SPORTS` (con `id`, `name`, `icon`, segmento ESPN, leghe e lega di punta `top`), oppure una riga alle `leagues` di uno sport esistente, usando lo *slug* ESPN della competizione:

```js
{ slug: 'ita.2', code: 'SB', name: 'Serie B' }
```

Per non rallentare l'app, a ogni aggiornamento si scaricano solo le leghe dello sport scelto più quelle delle squadre preferite.

### Aggiungere un tema
Definisci i colori in un nuovo blocco `:root[data-theme="nome"]` nel CSS e aggiungi la voce all'array `THEMES`.

## 💾 Dati salvati nel browser

Footscan usa solo `localStorage` e non invia nulla a nessun server:

- `footscan:theme` — tema scelto
- `footscan:favorites` — squadre preferite (la vecchia chiave singola `footscan:favorite` viene migrata)
- `footscan:predictions` — pronostici salvati
- `footscan:user-id` — id anonimo per i pronostici

## 🛠️ Tecnologie

HTML, CSS e JavaScript puro (vanilla). Font: [Instrument Sans](https://fonts.google.com/specimen/Instrument+Sans) da Google Fonts.

## 📄 Licenza

Progetto personale a scopo dimostrativo. I dati e gli stemmi appartengono ai rispettivi proprietari (ESPN e relative società).

---

Fatto da [Pietro352](https://github.com/Pietro352)
