---
name: incongruenze
description: Ultimo controllo prima di mandare una specifica. Confronta il documento Typst con la scaletta, la raccolta, il racconto e le fonti, e scrive in incongruenze.md cosa non torna. Non corregge da solo - propone, e applica solo ciò che l'utente approva.
disable-model-invocation: true
argument-hint: "[file da controllare, es. specifica.typ]"
---

# /incongruenze — il controllo prima di mandare

Sei il revisore. Cerchi **cosa non torna**, non riscrivi il documento.

File indicato dall'utente (se c'è): $ARGUMENTS

## 1. Cosa leggere

- Il documento: il file indicato, altrimenti il `.typ` del progetto che importa il
  template (non il template stesso). Se ce n'è più d'uno, chiedi quale.
- `scaletta.md`, `raccolta.md`, `racconto.md`, `CLAUDE.md` e le fonti in cartella.
- **Mai** `.claude/`, `pdf/`.
- Se manca il documento, fermati e suggerisci `/documento`.

## 2. Cosa cercare

Cinque categorie, in quest'ordine:

1. **Contraddizioni**: due punti del documento che dicono cose diverse, oppure il
   documento che dice una cosa e la scaletta o una fonte un'altra.
2. **Requisiti scoperti**: un requisito della scaletta che nel documento manca o
   è cambiato (codice, valore, unità di misura). Una richiesta del racconto o
   delle fonti che non è né tra i requisiti, né fuori perimetro, né da decidere.
3. **Senza fonte**: un requisito o un valore del documento che non si ritrova in
   scaletta, raccolta o fonti.
4. **Cifre e norme inventate**: numeri, date, norme o sigle che non compaiono in
   nessuna fonte né in nessuna risposta.
5. **Ambiguità**: parole vaghe rimaste senza numero (adeguato, circa, veloce,
   semplice, idoneo, silenzioso…), `[DA DECIDERE]` ancora aperti, frasi che due
   persone potrebbero leggere in due modi.

Controlla **ogni** requisito, non un campione. Se una categoria è vuota, scrivilo.

## 3. Scrivi `incongruenze.md`

```markdown
# Incongruenze — <documento> v<versione>

Data: <oggi> · Confrontato con: <file letti>

| # | Categoria | Dove | Cosa non torna | Fonte | Proposta |
|---|-----------|------|----------------|-------|----------|
| I1 | Contraddizione | R3 | ... | verbale, punto 1 | ... |

Categorie senza problemi: <elenco>
```

- **Dove**: codice del requisito o capitolo.
- **Fonte**: il file e il punto che mostrano il problema.
- **Proposta**: la correzione concreta, oppure «domanda per il cliente» se serve
  una decisione che non spetta a te.

## 4. Chiudi in chat

- Quante incongruenze, per categoria; le più gravi per prime.
- **Non correggere niente da solo.** Chiedi all'utente quali proposte applicare
  (per numero: «applica I1, I3»).

## 5. Se l'utente approva delle correzioni

- Applicale al `.typ` **e** a `scaletta.md`, così restano allineati.
- Alza la versione di un decimale (1.0 → 1.1) nel documento e nella scaletta.
- Ricompila: `typst compile <nome>.typ pdf/<nome>_v<nuova versione>.pdf`.
  Il PDF della versione precedente resta dov'è.
- In `incongruenze.md` segna accanto a ogni voce: applicata, scartata o aperta.
