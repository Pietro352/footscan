-- Footscan — pronostici (Turso / libSQL / SQLite)
--
-- I pronostici vivono PRIMA nel browser (localStorage, chiave
-- `footscan:predictions`): l'app funziona anche senza database.
-- Quando il database sarà attivo, questa tabella ne è la copia
-- lato server, con la stessa forma dei dati locali.
--
-- NON servono 10 GB: un pronostico pesa ~150 byte.
-- 10.000 pronostici = ~1,5 MB. Il piano gratuito di Turso
-- (o un SQLite locale) è più che sufficiente per partire.
-- Nessuna credenziale o segreto in questo file: l'URL del database
-- e il token vanno solo nelle variabili d'ambiente (Vercel).

CREATE TABLE IF NOT EXISTS predictions (
    id          TEXT PRIMARY KEY,              -- UUID generato dal client
    user_id     TEXT NOT NULL,                 -- id anonimo (localStorage `footscan:user-id`)
    match_id    TEXT NOT NULL,                 -- id evento ESPN
    sport       TEXT NOT NULL DEFAULT 'soccer',-- id sport (es. 'soccer', 'tennis')
    home_score  INTEGER NOT NULL CHECK (home_score >= 0),
    away_score  INTEGER NOT NULL CHECK (away_score >= 0),
    created_at  TEXT NOT NULL DEFAULT (datetime('now')),
    UNIQUE (user_id, match_id)                -- un solo pronostico per utente e partita
);

CREATE INDEX IF NOT EXISTS idx_predictions_match ON predictions (match_id);
CREATE INDEX IF NOT EXISTS idx_predictions_user  ON predictions (user_id);
CREATE INDEX IF NOT EXISTS idx_predictions_sport ON predictions (sport, created_at);
